<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令示例</h2>
    <div class="form-container">
      <div class="form-group">
        <label for="username">用户名:</label>
        <input 
          type="text" 
          id="username" 
          v-model="username" 
          v-focus
          placeholder="这个输入框会自动获得焦点"
          class="form-input"
        />
      </div>
      
      <div class="form-group">
        <label for="email">邮箱:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          placeholder="普通输入框"
          class="form-input"
        />
      </div>
      
      <div class="form-group">
        <label for="password">密码:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          v-focus:delay="1000"
          placeholder="这个输入框会在1秒后获得焦点"
          class="form-input"
        />
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el, binding) {
        // 检查元素是否为输入框或可聚焦元素
        if (el && typeof el.focus === 'function') {
          if (binding.value) {
            // 如果传递了值（如延迟时间），则延迟聚焦
            setTimeout(() => {
              el.focus();
            }, binding.value);
          } else {
            // 立即聚焦
            el.focus();
          }
        }
      }
    }
  },
  data() {
    return {
      username: '',
      email: '',
      password: ''
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  max-width: 500px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.form-container {
  margin-top: 20px;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.form-input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

.form-input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}
</style>