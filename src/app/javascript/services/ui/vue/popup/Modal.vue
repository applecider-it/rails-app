<script setup lang="ts">
defineProps<{
  isOpen: boolean;
  onClose: () => void;
  zIndexClass?: string;
}>();
</script>

<template>
  <div
    class="fixed inset-0 bg-black/50 flex justify-center items-center transition-opacity duration-500 ease-in-out"
    :class="[
      zIndexClass ? zIndexClass : 'z-60',
      isOpen
        ? 'opacity-100 pointer-events-auto'
        : 'opacity-0 pointer-events-none',
    ]"
    @click="onClose"
  >
    <div
      class="bg-white rounded-xl border-2 overflow-auto border-blue-900 p-6 shadow-xl w-full max-w-140 md:max-w-170 lg:max-w-190"
      @click.stop
    >
      <slot />
    </div>
  </div>
</template>
