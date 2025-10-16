import { useState } from 'react';

/**
 * Custom hook for managing a counter
 * @param {number} initialValue - Initial value for the counter (default: 0)
 * @returns {object} - Object containing count, increment, decrement, and reset functions
 */
const useCounter = (initialValue = 0) => {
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

  return { count, increment, decrement, reset };
};

export default useCounter;