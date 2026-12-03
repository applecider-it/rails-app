import Alpine from 'alpinejs';
import { App } from '@/services/application/window';
import Swiper from 'swiper';
import * as SwiperModules from 'swiper/modules';

declare global {
  interface Window {
    Alpine: typeof Alpine;
    App: typeof App;
    Swiper: typeof Swiper;
    SwiperModules: typeof SwiperModules;
  }
}
