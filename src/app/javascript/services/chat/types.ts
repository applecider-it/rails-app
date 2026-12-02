/** 表示上のチャットメッセージ */
export type ChatMessage = {
  message: string;
  user: {
    id: number;
    name: string;
  };
};

export type PusherUserInfo = {
  name: string;
};

export type PusherUser = {
  id: number;
  info: PusherUserInfo;
};
