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
          :class="{ 'error': errors.email }"
        />
        <span v-if="errors.email" class="error-message">{{ errors.email }}</span>
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          required 
          placeholder="Введите ваш пароль"
          :class="{ 'error': errors.password }"
        />
        <span v-if="errors.password" class="error-message">{{ errors.password }}</span>
      </div>
      
      <div class="form-group checkbox-group">
        <label>
          <input 
            type="checkbox" 
            v-model="rememberMe"
          />
          Запомнить меня
        </label>
      </div>
      
      <button type="submit" :disabled="loading" class="submit-btn">
        {{ loading ? 'Вход...' : 'Войти' }}
      </button>
      
      <div class="form-footer">
        <a href="#" @click.prevent="$emit('forgot-password')">Забыли пароль?</a>
        <a href="#" @click.prevent="$emit('register')">Создать аккаунт</a>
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
      rememberMe: false,
      loading: false,
      errors: {}
    }
  },
  methods: {
    validateForm() {
      let isValid = true;
      this.errors = {};
      
      // Проверка email
      if (!this.email) {
        this.errors.email = 'Email обязателен';
        isValid = false;
      } else if (!/\S+@\S+\.\S+/.test(this.email)) {
        this.errors.email = 'Email некорректен';
        isValid = false;
      }
      
      // Проверка пароля
      if (!this.password) {
        this.errors.password = 'Пароль обязателен';
        isValid = false;
      } else if (this.password.length < 6) {
        this.errors.password = 'Пароль должен содержать не менее 6 символов';
        isValid = false;
      }
      
      return isValid;
    },
    async handleSubmit() {
      if (!this.validateForm()) {
        return;
      }
      
      this.loading = true;
      
      try {
        // Здесь будет логика аутентификации
        // Например, вызов API
        await this.login();
        
        // Сообщаем родительскому компоненту об успешном входе
        this.$emit('login-success', {
          email: this.email,
          rememberMe: this.rememberMe
        });
      } catch (error) {
        console.error('Ошибка входа:', error);
        // Обработка ошибки входа
        this.$emit('login-error', error.message || 'Ошибка входа');
      } finally {
        this.loading = false;
      }
    },
    async login() {
      // Имитация API-вызова
      return new Promise((resolve) => {
        setTimeout(() => {
          console.log(`Попытка входа с email: ${this.email}`);
          resolve();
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
  padding: 20px;
}

.login-form {
  background: white;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.login-form h2 {
  text-align: center;
  margin-bottom: 24px;
  color: #333;
}

.form-group {
  margin-bottom: 16px;
}

.form-group label {
  display: block;
  margin-bottom: 6px;
  font-weight: 500;
  color: #555;
}

.form-group input {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

.form-group input.error {
  border-color: #e74c3c;
}

.error-message {
  color: #e74c3c;
  font-size: 14px;
  margin-top: 4px;
  display: block;
}

.checkbox-group {
  display: flex;
  align-items: center;
}

.checkbox-group input {
  width: auto;
  margin-right: 8px;
}

.submit-btn {
  width: 100%;
  padding: 12px;
  background-color: #3498db;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 16px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.submit-btn:hover:not(:disabled) {
  background-color: #2980b9;
}

.submit-btn:disabled {
  background-color: #bdc3c7;
  cursor: not-allowed;
}

.form-footer {
  margin-top: 16px;
  display: flex;
  justify-content: space-between;
}

.form-footer a {
  color: #3498db;
  text-decoration: none;
  font-size: 14px;
}

.form-footer a:hover {
  text-decoration: underline;
}
</style>