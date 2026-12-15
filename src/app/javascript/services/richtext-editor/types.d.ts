import '@tiptap/core';

declare module '@tiptap/core' {
  interface Commands<ReturnType> {
    columns: {
      insertColumns: (count?: 2 | 3) => ReturnType;
    };
  }
}
