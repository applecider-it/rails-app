<script setup lang="ts">
defineProps<{
  errors: Record<string, string[]>;
  field: string;
}>();
</script>

<template>
  <div v-if="field in errors" class="text-red-600">
    {{ errors[field][0] }}
  </div>
</template>
