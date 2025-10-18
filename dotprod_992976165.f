C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
C
C     Input:
C     A, B - Real arrays representing the two vectors
C     N - Integer representing the size of the vectors
C
C     Output:
C     RESULT - Real variable to store the dot product result
C
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
C
C     Initialize result to 0
      RESULT = 0.0
C
C     Calculate dot product by summing element-wise products
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END