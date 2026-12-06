type TweetUser = {
  id: number;
  name: string;
};

export type Tweet = {
  id: number;
  content: string;
  created_at: string;
  user: TweetUser;
};

export type TweetContainer = {
  tweet: Tweet;
};
