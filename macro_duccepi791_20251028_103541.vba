Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelWorksheet()
    ' Format an Excel worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146)  ' Dark blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the entire sheet
    With ws.Cells
        .VerticalAlignment = xlTop
        .WrapText = True
    End With
    
    ' Format borders for the data range
    Dim dataRange As Range
    Set dataRange = ws.UsedRange
    With dataRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1  ' Black
    End With
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240)  ' Light gray
    Next i
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub