import { useState } from 'react';

/**
 * useCounter - 一个使用 useState 的自定义 Hook
 * 用于管理计数器的状态，提供增加、减少和重置功能
 * 
 * @param {number} initialValue - 初始值，默认为 0
 * @returns {Object} 包含 count, increment, decrement, reset 的对象
 */
function useCounter(initialValue = 0) {
  const [count, setCount] = useState(initialValue);

  const increment = () => {
    setCount(prevCount => prevCount + 1);
  };

  const decrement = () => {
    setCount(prevCount => prevCount - 1);
  };

  const reset = () => {
    setCount(initialValue);
  };

  return {
    count,
    increment,
    decrement,
    reset
  };
}

export default useCounter;
