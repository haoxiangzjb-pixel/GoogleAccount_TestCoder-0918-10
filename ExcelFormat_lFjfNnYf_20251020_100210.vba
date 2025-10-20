' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set reference to the active worksheet
    Set ws = ActiveSheet
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format header row (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to used range
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format numeric columns (if any) with commas
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If cell.Value <> Int(cell.Value) Then
                cell.NumberFormat = "#,##0.00"
            Else
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    ' Adjust row height
    ws.Rows.RowHeight = 15
    
    ' Make the sheet look more professional
    ws.Range("A1").Select
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub

' Optional: Auto-run the macro when the workbook opens
Private Sub Workbook_Open()
    FormatExcelSheet
End Sub