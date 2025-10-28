C     Test program for the dot product subprogram
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 3)
      REAL A(N), B(N), RESULT
      
C     Initialize test vectors
      A(1) = 1.0
      A(2) = 2.0
      A(3) = 3.0
      
      B(1) = 4.0
      B(2) = 5.0
      B(3) = 6.0
      
C     Call the dot product subprogram
      CALL DOT_PRODUCT_VEC(A, B, N, RESULT)
      
C     Print the result
      PRINT *, 'Vector A: ', A(1), A(2), A(3)
      PRINT *, 'Vector B: ', B(1), B(2), B(3)
      PRINT *, 'Dot product: ', RESULT
      
      STOP
      END
      
C     Subprogram to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      IMPLICIT NONE
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END