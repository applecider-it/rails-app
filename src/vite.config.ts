import { defineConfig } from 'vite';
import RubyPlugin from 'vite-plugin-ruby';
import FullReload from 'vite-plugin-full-reload';
import path from 'path';
import vue from '@vitejs/plugin-vue';
import AutoImport from 'unplugin-auto-import/vite';

export default defineConfig({
  cacheDir: path.resolve(import.meta.dirname, 'tmp/vite-cache'),
  plugins: [
    RubyPlugin(),
    vue(),
    FullReload(
      [
        'config/routes.rb',
        'app/views/**/*',
        'data/info/*.yml',
        'config/locales/*.yml',
      ],
      {
        delay: 200,
      },
    ),
    AutoImport({
      imports: [{ '@/services/system/debug': ['traceLog'] }],
      // 型定義を自動生成
      dts: path.resolve(
        import.meta.dirname,
        'app/javascript/types/auto-imports.d.ts',
      ),
    }),
    ,
  ],
  resolve: {
    alias: {
      '@': path.resolve(import.meta.dirname, 'app/javascript'),
    },
  },
});
