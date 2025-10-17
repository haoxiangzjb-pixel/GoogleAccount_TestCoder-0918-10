<template>
  <div>
    <h2>Vue 自定义指令 - 聚焦输入框示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框没有自动聚焦" />
    <br><br>
    <input v-focus-once type="text" placeholder="这个输入框只在第一次渲染时聚焦" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 只在第一次渲染时聚焦的指令
    'focus-once': {
      mounted(el) {
        el.focus();
      }
    }
  },
  mounted() {
    // 演示如何在组件挂载后聚焦特定元素
    // 如果需要聚焦其他元素，可以在这里使用
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}
</style>