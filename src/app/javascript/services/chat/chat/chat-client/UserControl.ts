import type { Members } from 'pusher-js';

import { showToast } from '@/services/ui/message';

import { PusherUserSending, PusherUser } from '../../types';

/**
 * ユーザー管理
 */
export default class UserControl {
  private users: PusherUser[] = [];

  private setUsers: (users: PusherUser[]) => void;

  constructor(setUsers: (users: PusherUser[]) => void) {
    this.setUsers = setUsers;
  }

  /** 接続時 */
  public subscriptionSucceeded(members: Members) {
    const users: PusherUser[] = [];
    members.each((m: PusherUserSending) =>
      users.push(this.conertPusherUser(m)),
    );

    this.setupUsers(users);
  }

  /** 他のユーザーの接続時 */
  public memberAdded(m: PusherUserSending) {
    this.addUser(this.conertPusherUser(m));
  }

  /** 他のユーザーの離脱時 */
  public memberRemoved(m: PusherUserSending) {
    this.removeUser(this.conertPusherUser(m));
  }

  /** 通信用のPusherユーザー情報を内部処理用に変換 */
  private conertPusherUser(m: PusherUserSending): PusherUser {
    return {
      name: m.info.name,
      id: Number(m.id),
    };
  }

  /** ユーザー一覧セットアップ */
  private setupUsers(users: PusherUser[]) {
    this.users = users;
    this.refreshUsers();
  }

  /** ユーザー追加（重複防止付き） */
  private addUser(user: PusherUser) {
    const exists = this.users.some((u) => u.id === user.id);

    if (!exists) {
      console.log('push user', user);
      this.users.push(user);

      showToast(`${user.name}さんが、入室しました。`);

      this.refreshUsers();
    }
  }

  /** ユーザー削除 */
  private removeUser(user: PusherUser) {
    this.users = this.users.filter((u) => u.id !== user.id);

    showToast(`${user.name}さんが、退室しました。`);

    this.refreshUsers();
  }

  /** ユーザー一覧を反映 */
  private refreshUsers() {
    this.setUsers(this.users);
  }
}
