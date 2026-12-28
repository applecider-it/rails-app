type CommentAdminUser = {
  id: number;
  name: string;
};

export type Comment = {
  id: number;
  content: string;
  created_at: string;
  admin_user: CommentAdminUser;
};
