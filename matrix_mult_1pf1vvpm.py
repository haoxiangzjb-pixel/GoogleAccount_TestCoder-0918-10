#!/usr/bin/env python3
"""
NumPy Matrix Multiplication Script
This script demonstrates matrix multiplication using NumPy.
"""

import numpy as np

def main():
    print("NumPy Matrix Multiplication Example")
    print("=" * 40)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A (2x3):")
    print(matrix_a)
    print("\nMatrix B (3x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B (2x2):")
    print(result)
    
    # Demonstrate with random matrices of specified dimensions
    print("\n" + "=" * 40)
    print("Random Matrix Multiplication Example")
    
    rows_a, cols_a = 3, 4
    rows_b, cols_b = 4, 2
    
    rand_matrix_a = np.random.randint(1, 10, size=(rows_a, cols_a))
    rand_matrix_b = np.random.randint(1, 10, size=(rows_b, cols_b))
    
    print(f"\nRandom Matrix A ({rows_a}x{cols_a}):")
    print(rand_matrix_a)
    
    print(f"\nRandom Matrix B ({rows_b}x{cols_b}):")
    print(rand_matrix_b)
    
    rand_result = np.dot(rand_matrix_a, rand_matrix_b)
    print(f"\nResult of A × B ({rows_a}x{cols_b}):")
    print(rand_result)

if __name__ == "__main__":
    main()