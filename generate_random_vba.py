import random
import string
import os

def generate_random_filename(extension=".vba"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def main():
    # VBA代码内容
    vba_code = '''' VBA代码：使用循环填充Excel单元格
Sub FillCellsUsingLoop()
    Dim i As Integer
    Dim j As Integer
    
    ' 填充A1到E10的单元格，使用循环
    For i = 1 To 5 ' 列A到E (1到5)
        For j = 1 To 10 ' 行1到10
            Cells(j, i).Value = "Row " & j & ", Col " & i
        Next j
    Next i
    
    MsgBox "单元格填充完成！"
End Sub

' 另一个示例：填充数字序列
Sub FillNumberSequence()
    Dim i As Integer
    
    ' 在A列填充1到20的数字
    For i = 1 To 20
        Cells(i, 1).Value = i
    Next i
    
    MsgBox "数字序列填充完成！"
End Sub

' 填充随机数据的示例
Sub FillRandomData()
    Dim i As Integer
    Dim j As Integer
    
    Randomize ' 初始化随机数生成器
    
    ' 填充B1到F10的单元格，使用随机数
    For i = 2 To 6 ' 列B到F (2到6)
        For j = 1 To 10 ' 行1到10
            Cells(j, i).Value = Int(Rnd() * 100) ' 生成0-99的随机数
        Next j
    Next i
    
    MsgBox "随机数据填充完成！"
End Sub
'''
    
    # 生成随机文件名
    random_filename = generate_random_filename(".vba")
    
    # 写入文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(vba_code)
    
    print(f"VBA代码已保存到: {random_filename}")

if __name__ == "__main__":
    main()