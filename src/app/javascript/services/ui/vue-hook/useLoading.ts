import { ref } from 'vue';

/** ローディング用フック */
export function useLoading() {
  const isLoading = ref(false);

  const setIsLoading = (value: boolean) => {
    isLoading.value = value;
  };

  return {
    isLoading,
    setIsLoading,
  };
}
