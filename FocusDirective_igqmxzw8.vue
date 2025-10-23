<template>
  <div class="focus-directive-component">
    <h1>自定义聚焦指令演示</h1>
    <p>页面加载后，第一个输入框会自动获得焦点</p>
    
    <div class="input-group">
      <label>自动聚焦输入框:</label>
      <input 
        type="text" 
        v-model="input1" 
        v-focus
        placeholder="这个输入框会自动获得焦点"
        class="input-field"
      />
    </div>
    
    <div class="input-group">
      <label>带延迟的聚焦输入框:</label>
      <input 
        type="text" 
        v-model="input2" 
        v-focus.delay="1500"
        placeholder="这个输入框会在1.5秒后获得焦点"
        class="input-field"
      />
    </div>
    
    <div class="input-group">
      <label>普通输入框:</label>
      <input 
        type="text" 
        v-model="input3" 
        placeholder="这个输入框需要手动点击"
        class="input-field"
      />
    </div>
    
    <div class="input-group">
      <label>条件聚焦输入框:</label>
      <input 
        type="text" 
        v-model="input4" 
        v-focus="shouldFocus"
        placeholder="根据条件决定是否聚焦"
        class="input-field"
      />
      <button @click="toggleFocusCondition" class="toggle-btn">
        切换聚焦条件
      </button>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveComponent',
  data() {
    return {
      input1: '',
      input2: '',
      input3: '',
      input4: '',
      shouldFocus: true
    }
  },
  methods: {
    toggleFocusCondition() {
      this.shouldFocus = !this.shouldFocus;
    }
  },
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el, binding) {
        // 检查绑定值是否为对象，以支持修饰符
        if (binding.arg === 'delay') {
          // 如果指定了延迟时间
          const delay = typeof binding.value === 'number' ? binding.value : 1000;
          setTimeout(() => {
            if (el && typeof el.focus === 'function') {
              el.focus();
            }
          }, delay);
        } else if (typeof binding.value === 'boolean') {
          // 如果绑定的是布尔值，只有为true时才聚焦
          if (binding.value && el && typeof el.focus === 'function') {
            el.focus();
          }
        } else if (binding.value === undefined || binding.value === null) {
          // 如果没有绑定值，直接聚焦
          if (el && typeof el.focus === 'function') {
            el.focus();
          }
        }
      },
      updated(el, binding) {
        // 在数据更新时也检查是否需要聚焦
        if (typeof binding.value === 'boolean' && binding.value && el && typeof el.focus === 'function') {
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
.focus-directive-component {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

h1 {
  text-align: center;
  color: #333;
  margin-bottom: 20px;
}

p {
  text-align: center;
  color: #666;
  margin-bottom: 30px;
}

.input-group {
  margin-bottom: 20px;
}

.input-group label {
  display: block;
  margin-bottom: 8px;
  font-weight: bold;
  color: #444;
}

.input-field {
  width: 100%;
  padding: 12px;
  border: 2px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
  transition: border-color 0.3s;
}

.input-field:focus {
  outline: none;
  border-color: #4CAF50;
  box-shadow: 0 0 5px rgba(76, 175, 80, 0.3);
}

.toggle-btn {
  margin-top: 10px;
  padding: 10px 15px;
  background-color: #2196F3;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
}

.toggle-btn:hover {
  background-color: #1976D2;
}
</style>