Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any date columns (if detected)
    Dim cell As Range
    For Each cell In ActiveSheet.UsedRange
        If IsDate(cell.Value) And cell.Value <> "" Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Apply alternating row colors
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ActiveSheet.UsedRange.Rows.Count + ActiveSheet.UsedRange.Row - 1
    lastCol = ActiveSheet.UsedRange.Columns.Count + ActiveSheet.UsedRange.Column - 1
    
    Dim i As Long
    For i = 2 To lastRow ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then ' Even rows
            Range(Cells(i, 1), Cells(i, lastCol)).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub