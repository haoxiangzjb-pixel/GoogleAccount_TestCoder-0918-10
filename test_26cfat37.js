const { expect } = require('chai');
const { add, subtract } = require('./mathUtils');

describe('Math Utility Functions', function() {
  describe('add function', function() {
    it('should add two positive numbers correctly', function() {
      const result = add(2, 3);
      expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', function() {
      const result = add(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', function() {
      const result = add(5, -3);
      expect(result).to.equal(2);
    });

    it('should throw an error when first argument is not a number', function() {
      expect(() => add('not a number', 5)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
      expect(() => add(5, null)).to.throw('Both arguments must be numbers');
    });
  });

  describe('subtract function', function() {
    it('should subtract two positive numbers correctly', function() {
      const result = subtract(5, 3);
      expect(result).to.equal(2);
    });

    it('should subtract two negative numbers correctly', function() {
      const result = subtract(-5, -3);
      expect(result).to.equal(-2);
    });

    it('should subtract a larger number from a smaller one', function() {
      const result = subtract(3, 5);
      expect(result).to.equal(-2);
    });

    it('should throw an error when first argument is not a number', function() {
      expect(() => subtract('not a number', 5)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
      expect(() => subtract(5, undefined)).to.throw('Both arguments must be numbers');
    });
  });
});