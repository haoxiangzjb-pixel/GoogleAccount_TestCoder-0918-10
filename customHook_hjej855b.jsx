import { useState } from 'react';

// 自定义Hook：useLocalStorage
const useLocalStorage = (key, initialValue) => {
  // 获取存储的值或初始值
  const [storedValue, setStoredValue] = useState(() => {
    try {
      const item = window.localStorage.getItem(key);
      return item ? JSON.parse(item) : initialValue;
    } catch (error) {
      console.error(`Error reading localStorage key "${key}":`, error);
      return initialValue;
    }
  });

  // 更新值的函数
  const setValue = (value) => {
    try {
      // 更新状态
      setStoredValue(value);
      // 保存到localStorage
      window.localStorage.setItem(key, JSON.stringify(value));
    } catch (error) {
      console.error(`Error setting localStorage key "${key}":`, error);
    }
  };

  return [storedValue, setValue];
};

export default useLocalStorage;