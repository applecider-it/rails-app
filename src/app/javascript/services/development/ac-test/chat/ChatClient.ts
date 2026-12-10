import consumer from '@/channels/consumer';
import { showToast } from '@/services/ui/message';

import { sendApi } from '@/services/api/http';
import { getCurrentUser } from '@/services/application/application';
import { User } from '@/services/application/types';

import { ChatMessage, ChatUser } from '../types';

/**
 * チャットクライアント
 */
export default class ChatClient {
  private room: string;
  private user: User;

  private addMessage: (data: ChatMessage) => void;

  constructor(room: string, addMessage: (data: ChatMessage) => void) {
    this.room = room;
    this.addMessage = addMessage;
    this.user = getCurrentUser() as User;

    console.log('this.room', this.room);

    // ActionCable 接続
    consumer.subscriptions.create(
      { channel: 'ChatChannel', room: this.room },
      {
        received: (data: any) => this.onMessage(data),
      },
    );

    // WebSocketは、ページ遷移しても停止状態で保持されるので、明示的に切断処理をする
    window.addEventListener('pagehide', () => {
      consumer.disconnect();
    });
  }

  /** ActionCableメッセージ受信 */
  private onMessage(data: any) {
    console.log('受信:', data);
    if (data.type === 'message') {
      this.addMessage(data.data as ChatMessage);
    } else if (data.type === 'subscribed') {
      if (data.data.id !== this.user.id) {
        this.addUser(data.data);
      }
    } else if (data.type === 'unsubscribed') {
      if (data.data.id !== this.user.id) {
        this.removeUser(data.data);
      }
    }
  }

  /** ユーザー追加 */
  private addUser(user: ChatUser) {
    showToast(`${user.name}さんが、入室しました。`);
  }

  /** ユーザー削除 */
  private removeUser(user: ChatUser) {
    showToast(`${user.name}さんが、退室しました。`);
  }

  /** メッセージ送信 */
  async sendMessage(message: string) {
    console.log('sendMessage', message);

    await this.sendApi(message);
  }

  /** APIでメッセージ送信 */
  private async sendApi(message: string) {
    const data: any = { message, room: this.room };
    console.log(data);

    const url = '/development/ac_test_store';

    const response = await sendApi('POST', url, data);

    console.log('response.data', response.data);
  }
}
