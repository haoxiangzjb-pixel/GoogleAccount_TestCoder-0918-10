import numpy as np

def perform_matrix_multiplication():
    """
    Performs matrix multiplication using NumPy
    """
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of matrix multiplication (A * B):")
    print(result)
    print(f"\nResult shape: {result.shape}")
    
    # Also demonstrate using the @ operator (Python 3.5+)
    result_operator = matrix_a @ matrix_b
    print("\nUsing @ operator (should be the same result):")
    print(np.allclose(result, result_operator))  # Verify they're the same
    
    return result

if __name__ == "__main__":
    perform_matrix_multiplication()