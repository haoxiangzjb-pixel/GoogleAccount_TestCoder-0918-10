Sub FillCellsLoop()
    Dim i As Integer
    Dim ws As Worksheet
    
    ' 设置工作表为当前活动工作表
    Set ws = ActiveSheet
    
    ' 使用循环填充单元格A1到A10
    For i = 1 To 10
        ws.Cells(i, 1).Value = "数值: " & i
    Next i
    
End Sub
