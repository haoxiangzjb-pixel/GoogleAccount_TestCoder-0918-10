C     Subprogram to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT(A, B, N, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program to demonstrate the usage of the DOT_PRODUCT subroutine
      PROGRAM TEST_DOT_PRODUCT
      REAL A(5), B(5), RESULT
      
      DATA A /1.0, 2.0, 3.0, 4.0, 5.0/
      DATA B /2.0, 3.0, 4.0, 5.0, 6.0/
      
      CALL DOT_PRODUCT(A, B, 5, RESULT)
      
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END