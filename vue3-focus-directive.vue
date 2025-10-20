<template>
  <div>
    <h2>Vue 3 Focus Input Directive Example (Composition API)</h2>
    <input v-focus type="text" placeholder="This input will be automatically focused" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
  </div>
</template>

<script>
import { defineComponent } from 'vue'

export default defineComponent({
  name: 'Vue3FocusDirective',
  directives: {
    focus: {
      mounted(el) {
        el.focus()
      }
    }
  }
})
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>