import { defineConfig } from 'vite';
import RubyPlugin from 'vite-plugin-ruby';
import FullReload from 'vite-plugin-full-reload';
import path from 'path';
import vue from '@vitejs/plugin-vue';

export default defineConfig({
  cacheDir: path.resolve(import.meta.dirname, 'tmp/vite-cache'),
  plugins: [
    RubyPlugin(),
    vue(),
    FullReload(['config/routes.rb', 'app/views/**/*', 'data/info/*.yml'], {
      delay: 200,
    }),
  ],
  resolve: {
    alias: {
      '@': path.resolve(import.meta.dirname, 'app/javascript'),
    },
  },
});
