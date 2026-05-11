Option Explicit

Sub SalvarDadosEmArquivoAleatorio()
    Dim ws As Worksheet
    Dim dadosArray() As Variant
    Dim ultimoLinha As Long
    Dim ultimaColuna As Long
    Dim nomeAleatorio As String
    Dim caminhoArquivo As String
    Dim i As Long, j As Long
    
    ' Define a planilha ativa (ou altere para o nome da sua planilha)
    Set ws = ActiveSheet
    
    ' Descobre o último linha e coluna com dados
    ultimoLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Verifica se há dados na planilha
    If ultimoLinha < 1 Or ultimaColuna < 1 Then
        MsgBox "Não há dados na planilha!", vbExclamation
        Exit Sub
    End If
    
    ' Redimensiona o array para armazenar todos os dados
    ReDim dadosArray(1 To ultimoLinha, 1 To ultimaColuna)
    
    ' Carrega os dados da planilha para o array
    For i = 1 To ultimoLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gera um nome aleatório para o arquivo
    Randomize
    nomeAleatorio = "Dados_" & Format(Now, "yyyymmdd_hhnnss") & "_" & Int((999999 * Rnd) + 100000)
    
    ' Define o caminho completo do arquivo (salva na mesma pasta da planilha atual)
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeAleatorio & ".xlsx"
    
    ' Cria uma nova pasta de trabalho para salvar os dados
    Dim wbNovo As Workbook
    Set wbNovo = Workbooks.Add
    
    ' Copia os dados do array para a nova planilha
    With wbNovo.Sheets(1)
        For i = 1 To ultimoLinha
            For j = 1 To ultimaColuna
                .Cells(i, j).Value = dadosArray(i, j)
            Next j
        Next i
    End With
    
    ' Salva o arquivo com o nome aleatório
    wbNovo.SaveAs Filename:=caminhoArquivo, FileFormat:=xlOpenXMLWorkbook
    
    ' Fecha a nova pasta de trabalho
    wbNovo.Close SaveChanges:=False
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso!" & vbCrLf & _
           "Arquivo: " & nomeAleatorio & ".xlsx" & vbCrLf & _
           "Caminho: " & caminhoArquivo, vbInformation
    
End Sub
