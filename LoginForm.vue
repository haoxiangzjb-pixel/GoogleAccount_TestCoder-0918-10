<template>
  <div class="login-form-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          required 
          placeholder="Введите ваш email"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          required 
          placeholder="Введите ваш пароль"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="isSubmitting">
          {{ isSubmitting ? 'Вход...' : 'Войти' }}
        </button>
      </div>
      
      <div v-if="error" class="error-message">
        {{ error }}
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      isSubmitting: false,
      error: null
    }
  },
  methods: {
    async handleSubmit() {
      this.isSubmitting = true;
      this.error = null;
      
      try {
        // Здесь должна быть логика аутентификации
        // Например, вызов API для проверки учетных данных
        await this.login({ email: this.email, password: this.password });
        
        // После успешного входа можно эмитировать событие
        this.$emit('login-success', { email: this.email });
      } catch (err) {
        this.error = err.message || 'Ошибка при входе';
      } finally {
        this.isSubmitting = false;
      }
    },
    
    // Заглушка для метода входа
    login(credentials) {
      // В реальном приложении здесь будет HTTP-запрос
      return new Promise((resolve, reject) => {
        // Имитация асинхронной операции
        setTimeout(() => {
          if (credentials.email === 'user@example.com' && credentials.password === 'password') {
            resolve({ success: true });
          } else {
            reject(new Error('Неверный email или пароль'));
          }
        }, 1000);
      });
    }
  }
}
</script>

<style scoped>
.login-form-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

button {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
}

button:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
}

.error-message {
  color: #dc3545;
  text-align: center;
  margin-top: 1rem;
}
</style>