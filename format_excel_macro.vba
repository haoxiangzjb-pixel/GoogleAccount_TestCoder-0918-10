' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set the active worksheet
    Set ws = ActiveSheet
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format header row (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to used range
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Format currency columns (if any)
    Dim col As Long
    For col = 1 To lastCol
        If ws.Cells(1, col).Value Like "*Amount*" Or _
           ws.Cells(1, col).Value Like "*Price*" Or _
           ws.Cells(1, col).Value Like "*Cost*" Or _
           ws.Cells(1, col).Value Like "*Total*" Then
            ws.Columns(col).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    ' Adjust row heights
    ws.Rows.RowHeight = 15
    
    ' Add a title at the top
    ws.Range("A1").Select
    ws.Range("A1").Activate
    MsgBox "Excel sheet has been formatted successfully!", vbInformation, "Formatting Complete"
End Sub