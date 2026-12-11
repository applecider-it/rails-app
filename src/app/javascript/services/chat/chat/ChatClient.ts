import type { Members, PresenceChannel } from 'pusher-js';

import { pusher, delimiterString } from '@/services/api/pusher';
import { sendApi } from '@/services/api/http';

import { ChatMessage, PusherUserSending, PusherUser } from '../types';

import UserControl from './chat-client/UserControl';

/**
 * チャットクライアント
 */
export default class ChatClient {
  private room: string;
  private userControl: UserControl;

  private addMessage: (data: ChatMessage) => void;

  constructor(
    room: string,
    addMessage: (data: ChatMessage) => void,
    setUsers: (users: PusherUser[]) => void,
  ) {
    this.userControl = new UserControl(setUsers);
    this.room = room;
    this.addMessage = addMessage;

    console.log('this.room', this.room);

    this.connectPusher();
  }

  /** Pusherに接続 */
  private connectPusher() {
    const channelBaseId = 'presence-rails-chat-channel';
    const channelId = `${channelBaseId}${delimiterString}${this.room}`;

    // pusher 接続
    const channel = pusher.subscribe(channelId) as PresenceChannel;

    // WebSocketは、ページ遷移しても停止状態で保持されるので、明示的に切断処理をする
    window.addEventListener('pagehide', () => {
      pusher.disconnect();
    });

    channel.bind('new-message', (data: ChatMessage) => this.onMessage(data));

    // 接続時
    channel.bind('pusher:subscription_succeeded', (members: Members) => {
      this.userControl.subscriptionSucceeded(members);
    });

    // 他のユーザーの接続時
    channel.bind('pusher:member_added', (m: PusherUserSending) => {
      this.userControl.memberAdded(m);
    });

    // 他のユーザーの離脱時
    channel.bind('pusher:member_removed', (m: PusherUserSending) => {
      this.userControl.memberRemoved(m);
    });
  }

  /** Pusherメッセージ受信 */
  private onMessage(data: ChatMessage) {
    console.log('受信:', data);
    this.addMessage(data);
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

    const url = '/chat/store';

    const response = await sendApi('POST', url, data);

    console.log('response.data', response.data);
  }
}
