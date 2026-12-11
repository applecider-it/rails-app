/** 表示上のチャットメッセージ */
export type ChatMessage = {
  message: string;
  user: {
    id: number;
    name: string;
  };
};

/** Pusherの内部処理用のユーザー */
export type PusherUser = {
  id: number;
  name: string;
};

/** Pusherの通信用のユーザー */
export type PusherUserSending = {
  /** ID: Pusherの内部的な理由で文字列になっている */
  id: string;
  info: {
    name: string;
  };
};
