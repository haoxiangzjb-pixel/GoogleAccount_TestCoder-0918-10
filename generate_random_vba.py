import random
import string
import os

def generate_random_vba():
    # VBA macro code to format an Excel sheet
    vba_code = '''Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set the worksheet to work with (current active sheet)
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as an example
    With ws.Columns(1)
        .HorizontalAlignment = xlCenter
        .ColumnWidth = 15
    End With
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Freeze the top row
    ws.Cells(2, 1).Select
    ActiveWindow.FreezePanes = True
    
    ' Display a message when formatting is complete
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub'''

    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"{random_name}.vba"
    
    # Write the VBA code to the randomly named file
    with open(filename, 'w') as f:
        f.write(vba_code)
    
    print(f"VBA macro saved to: {filename}")
    return filename

if __name__ == "__main__":
    generate_random_vba()