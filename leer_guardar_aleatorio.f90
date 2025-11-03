program leer_guardar_aleatorio
    implicit none
    integer, parameter :: max_datos = 100
    integer :: datos(max_datos)
    integer :: i, n_datos, io_status
    character(len=20) :: entrada_nombre = "datos_entrada.txt"
    character(len=50) :: salida_nombre
    integer :: random_num
    real :: random_real
    
    ! Abrir y leer el archivo de entrada
    open(unit=10, file=entrada_nombre, status='old', iostat=io_status)
    if (io_status /= 0) then
        write(*,*) 'Error: No se pudo abrir el archivo de entrada: ', entrada_nombre
        stop
    end if
    
    ! Contar el número de datos
    n_datos = 0
    do
        read(10, *, iostat=io_status)
        if (io_status /= 0) exit
        n_datos = n_datos + 1
        if (n_datos >= max_datos) then
            write(*,*) 'Error: Número máximo de datos excedido'
            close(10)
            stop
        end if
    end do
    
    ! Volver al inicio del archivo
    rewind(10)
    
    ! Leer los datos
    do i = 1, n_datos
        read(10, *) datos(i)
    end do
    
    close(10)
    
    ! Generar un número aleatorio para el nombre del archivo
    call random_number(random_real)
    random_num = int(random_real * 10000)  ! Convertir a entero entre 0 y 9999
    
    ! Crear nombre de archivo con el número aleatorio
    write(salida_nombre, '(A,I0,A)') 'datos_salida_', random_num, '.txt'
    
    ! Abrir archivo de salida con el nombre aleatorio
    open(unit=20, file=salida_nombre, status='new', iostat=io_status)
    if (io_status /= 0) then
        write(*,*) 'Error: No se pudo crear el archivo de salida: ', salida_nombre
        stop
    end if
    
    ! Escribir los datos en el archivo de salida
    do i = 1, n_datos
        write(20, *) datos(i)
    end do
    
    close(20)
    
    ! Mostrar información
    write(*,*) 'Datos leídos del archivo: ', entrada_nombre
    write(*,*) 'Datos escritos en el archivo: ', salida_nombre
    write(*,*) 'Número de datos procesados: ', n_datos
    write(*,*) 'Contenido:'
    do i = 1, n_datos
        write(*,*) '  ', datos(i)
    end do

end program leer_guardar_aleatorio