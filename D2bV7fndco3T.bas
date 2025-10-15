' VBA Function to calculate sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range and returns the sum of all numeric values in that range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add to total if it's a number
    For Each cell In rng
        If IsNumeric(cell.Value) And Not IsEmpty(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative version that can handle multiple ranges
Function SumMultipleRanges(ParamArray ranges() As Variant) As Double
    Dim i As Integer
    Dim rng As Range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each provided range
    For i = LBound(ranges) To UBound(ranges)
        Set rng = ranges(i)
        For Each cell In rng
            If IsNumeric(cell.Value) And Not IsEmpty(cell.Value) Then
                total = total + cell.Value
            End If
        Next cell
    Next i
    
    SumMultipleRanges = total
End Function