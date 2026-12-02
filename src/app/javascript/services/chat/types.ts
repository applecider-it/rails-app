/** 表示上のチャットメッセージ */
export type ChatMessage = {
  message: string;
  user: {
    id: number;
    name: string;
  };
};

export type PusherUser = {
  id: number;
  name: string;
};

export type PusherUserSending = {
  id: string;
  info: {
    name: string;
  };
};
