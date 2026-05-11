! Função Fortran para calcular a raiz quadrada
function sqrt_calc(x) result(res)
    implicit none
    real, intent(in) :: x
    real :: res
    
    if (x < 0.0) then
        res = -1.0  ! Retorna -1 para números negativos (erro)
    else
        res = sqrt(x)
    end if
end function sqrt_calc
