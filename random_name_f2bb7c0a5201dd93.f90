module sqrt_module
    implicit none
contains
    ! Fortran function to calculate the square root of a number
    real function calculate_sqrt(x)
        implicit none
        real, intent(in) :: x
        ! Calculate square root using Newton's method
        real :: guess, new_guess
        integer :: iter
        
        ! Check for negative input
        if (x < 0.0) then
            print *, 'Error: Cannot calculate square root of negative number'
            calculate_sqrt = -1.0  ! Return error value
            return
        end if
        
        if (x == 0.0) then
            calculate_sqrt = 0.0
            return
        end if
        
        ! Initial guess
        guess = x / 2.0
        
        ! Newton's method iterations
        do iter = 1, 20
            new_guess = 0.5 * (guess + x / guess)
            if (abs(new_guess - guess) < 1.0e-7) then
                exit
            end if
            guess = new_guess
        end do
        
        calculate_sqrt = new_guess
    end function calculate_sqrt
end module sqrt_module

! Example program to test the function
program test_sqrt
    use sqrt_module
    implicit none
    real :: input_val, result
    
    ! Test the function
    input_val = 25.0
    result = calculate_sqrt(input_val)
    print *, 'Square root of', input_val, 'is', result
    
    input_val = 16.0
    result = calculate_sqrt(input_val)
    print *, 'Square root of', input_val, 'is', result
    
    input_val = 2.0
    result = calculate_sqrt(input_val)
    print *, 'Square root of', input_val, 'is', result
end program test_sqrt