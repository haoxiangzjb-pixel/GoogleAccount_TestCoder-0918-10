! Função Fortran para calcular a raiz quadrada
function calcular_raiz_quadrada(x) result(raiz)
    implicit none
    real, intent(in) :: x
    real :: raiz
    
    ! Verifica se o número é negativo
    if (x < 0.0) then
        print *, 'Erro: Não é possível calcular a raiz quadrada de um número negativo'
        raiz = -1.0  ! Valor de erro
        return
    end if
    
    ! Calcula a raiz quadrada
    raiz = sqrt(x)
end function calcular_raiz_quadrada

! Programa principal para testar a função
program teste_raiz
    implicit none
    real :: numero, resultado
    
    ! Exemplo de uso
    numero = 25.0
    resultado = calcular_raiz_quadrada(numero)
    
    print *, 'A raiz quadrada de', numero, 'é', resultado
    
    ! Testando com outro número
    numero = 16.0
    resultado = calcular_raiz_quadrada(numero)
    
    print *, 'A raiz quadrada de', numero, 'é', resultado
end program teste_raiz