Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming dates might be in certain columns)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format numeric columns (add thousand separators)
    Dim r As Range
    For Each r In ws.UsedRange
        If IsNumeric(r.Value) And Not IsDate(r.Value) Then
            If r.Value <> "" Then
                If r.Value > 999 Then
                    r.NumberFormat = "#,##0.00"
                End If
            End If
        End If
    Next r
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub