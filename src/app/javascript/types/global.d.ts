import Alpine from 'alpinejs';
import { App } from '@/services/application/window';
import { App as AppAdmin } from '@/services/admin/application/window';
import Swiper from 'swiper';
import * as SwiperModules from 'swiper/modules';

declare global {
  interface Window {
    Alpine: typeof Alpine;
    App: typeof App | typeof AppAdmin;
    Swiper: typeof Swiper;
    SwiperModules: typeof SwiperModules;
  }
}
