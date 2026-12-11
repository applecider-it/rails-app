import { ref } from 'vue';
import type { Members } from 'pusher-js';

import { showToast } from '@/services/ui/message';

import { PusherUserSending, PusherUser } from '../../types';

/**
 * ユーザー管理
 */
export function useUsers() {
  const userList = ref<PusherUser[]>([]);

  /** 接続時 */
  const subscriptionSucceeded = (members: Members) => {
    const users: PusherUser[] = [];
    members.each((m: PusherUserSending) => users.push(conertPusherUser(m)));

    userList.value = users;
  };

  /** 他のユーザーの接続時 */
  const memberAdded = (m: PusherUserSending) => {
    const user = conertPusherUser(m);
    const exists = userList.value.some((u) => u.id === user.id);

    if (!exists) {
      console.log('push user', user);
      userList.value.push(user);

      showToast(`${user.name}さんが、入室しました。`);
    }
  };

  /** 他のユーザーの離脱時 */
  const memberRemoved = (m: PusherUserSending) => {
    const user = conertPusherUser(m);
    userList.value = userList.value.filter((u) => u.id !== user.id);

    showToast(`${user.name}さんが、退室しました。`);
  };

  /** 通信用のPusherユーザー情報を内部処理用に変換 */
  const conertPusherUser = (m: PusherUserSending): PusherUser => {
    return {
      name: m.info.name,
      id: Number(m.id),
    };
  };

  return {
    userList,
    subscriptionSucceeded,
    memberAdded,
    memberRemoved,
  };
}
