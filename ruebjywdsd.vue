<template>
  <div class="auth-container">
    <div class="auth-card">
      <h2 class="auth-title">Вход в аккаунт</h2>
      
      <form @submit.prevent="onSubmit" class="auth-form">
        <div class="input-group">
          <label for="username">Имя пользователя или email</label>
          <input
            id="username"
            v-model="credentials.username"
            type="text"
            placeholder="Введите имя пользователя или email"
            required
          />
        </div>
        
        <div class="input-group">
          <label for="password">Пароль</label>
          <input
            id="password"
            v-model="credentials.password"
            type="password"
            placeholder="Введите пароль"
            required
          />
        </div>
        
        <div class="options">
          <label class="remember-me">
            <input type="checkbox" v-model="rememberMe" />
            <span>Запомнить меня</span>
          </label>
          
          <a href="#" class="forgot-password">Забыли пароль?</a>
        </div>
        
        <button type="submit" :disabled="loading" class="login-button">
          <span v-if="loading">Вход...</span>
          <span v-else>Войти</span>
        </button>
      </form>
      
      <div v-if="error" class="error">{{ error }}</div>
      
      <div class="signup-link">
        Нет аккаунта? <a href="#">Зарегистрироваться</a>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AuthComponent',
  data() {
    return {
      credentials: {
        username: '',
        password: ''
      },
      rememberMe: false,
      loading: false,
      error: null
    }
  },
  methods: {
    async onSubmit() {
      this.loading = true;
      this.error = null;
      
      try {
        // Simulate authentication process
        await new Promise(resolve => setTimeout(resolve, 1500));
        
        // Validation
        if (!this.credentials.username || !this.credentials.password) {
          this.error = 'Пожалуйста, заполните все поля';
          return;
        }
        
        console.log('Login attempt with:', this.credentials);
        
        // Here would be the actual authentication logic
        // For example: const response = await loginAPI(this.credentials);
        
        // Simulate successful login
        alert(`Добро пожаловать, ${this.credentials.username}!`);
        
      } catch (err) {
        this.error = 'Ошибка входа. Проверьте свои данные и попробуйте снова.';
      } finally {
        this.loading = false;
      }
    }
  }
}
</script>

<style scoped>
.auth-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  padding: 20px;
}

.auth-card {
  background: white;
  border-radius: 10px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
  padding: 40px;
  width: 100%;
  max-width: 450px;
}

.auth-title {
  text-align: center;
  margin-bottom: 30px;
  color: #333;
  font-size: 28px;
  font-weight: 600;
}

.auth-form {
  display: flex;
  flex-direction: column;
}

.input-group {
  margin-bottom: 20px;
}

.input-group label {
  display: block;
  margin-bottom: 8px;
  color: #555;
  font-weight: 500;
}

.input-group input {
  width: 100%;
  padding: 14px;
  border: 2px solid #e1e1e1;
  border-radius: 6px;
  font-size: 16px;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

.input-group input:focus {
  outline: none;
  border-color: #667eea;
}

.options {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
  font-size: 14px;
}

.remember-me {
  display: flex;
  align-items: center;
  cursor: pointer;
}

.remember-me input {
  margin-right: 8px;
}

.forgot-password {
  color: #667eea;
  text-decoration: none;
}

.forgot-password:hover {
  text-decoration: underline;
}

.login-button {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  padding: 16px;
  border-radius: 6px;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  transition: opacity 0.3s;
}

.login-button:hover:not(:disabled) {
  opacity: 0.9;
}

.login-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.error {
  background-color: #ffebee;
  color: #c62828;
  padding: 12px;
  border-radius: 6px;
  margin-top: 20px;
  text-align: center;
  font-weight: 500;
}

.signup-link {
  text-align: center;
  margin-top: 25px;
  color: #666;
}

.signup-link a {
  color: #667eea;
  text-decoration: none;
  font-weight: 500;
}

.signup-link a:hover {
  text-decoration: underline;
}
</style>