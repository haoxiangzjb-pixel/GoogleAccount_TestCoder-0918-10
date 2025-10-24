' Функция VBA для вычисления суммы ячеек
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Альтернативная версия - сумма с проверкой на ошибки
Function SumCellsSafe(rng As Range) As Variant
    On Error GoTo ErrorHandler
    Dim cell As Range
    Dim total As Double
    
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) And Not IsError(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCellsSafe = total
    Exit Function
    
ErrorHandler:
    SumCellsSafe = CVErr(xlErrValue)
End Function