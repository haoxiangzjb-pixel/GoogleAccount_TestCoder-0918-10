const assert = require('assert');
const { addNumbers } = require('./calculate');

// Mocha test for the addNumbers function
describe('addNumbers function', () => {
  it('should add two positive numbers correctly', () => {
    const result = addNumbers(2, 3);
    assert.equal(result, 5);
  });

  it('should add two negative numbers correctly', () => {
    const result = addNumbers(-2, -3);
    assert.equal(result, -5);
  });

  it('should add a positive and negative number correctly', () => {
    const result = addNumbers(5, -3);
    assert.equal(result, 2);
  });

  it('should throw an error when first argument is not a number', () => {
    assert.throws(() => addNumbers('a', 3), Error, 'Both arguments must be numbers');
  });

  it('should throw an error when second argument is not a number', () => {
    assert.throws(() => addNumbers(3, null), Error, 'Both arguments must be numbers');
  });
});