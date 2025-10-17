<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <p>第一个输入框会在挂载时自动聚焦</p>
    <input v-focus type="text" placeholder="这个输入框会在挂载时自动聚焦" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动聚焦" />
    <br><br>
    <input v-focus-delay="2000" type="text" placeholder="这个输入框会在2秒后聚焦" />
    <br><br>
    <input v-focus-select type="text" value="这段文字会被选中" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 基础聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    'focus-delay': {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
      }
    },
    // 聚焦并选中内容的指令
    'focus-select': {
      mounted(el) {
        el.focus();
        el.select();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
  width: 300px;
}
</style>