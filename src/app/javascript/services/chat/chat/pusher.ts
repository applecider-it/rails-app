import { PusherUserSending, PusherUser } from '../types';

/** 通信用のPusherユーザー情報を内部処理用に変換 */
export const conertPusherUser = (m: PusherUserSending): PusherUser => {
  return {
    name: m.info.name,
    id: Number(m.id),
  };
};
