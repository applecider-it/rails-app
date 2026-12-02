/** チャットユーザー */
export type ChatUser = {
  id: number;
  name: string;
};

/** チャットメッセージ */
export type ChatMessage = {
  message: string;
  user: ChatUser;
};
