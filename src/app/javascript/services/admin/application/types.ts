/** ログイン中の管理者 */
export type CurrentAdminUser = {
  id: number;
  name: string;
  is_superuser: boolean;
};
