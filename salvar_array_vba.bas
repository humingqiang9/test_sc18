Sub SalvarArrayComNomeAleatorio()
    Dim ws As Worksheet
    Dim arrDados() As Variant
    Dim ultimoLinha As Long
    Dim ultimoColuna As Long
    Dim i As Long, j As Long
    Dim caminhoSalvar As String
    Dim nomeArquivo As String
    
    ' Definir a planilha de origem (pode ajustar conforme necessário)
    Set ws = ThisWorkbook.Sheets("Sheet1") ' Altere para o nome da sua planilha
    
    ' Encontrar o último row e coluna com dados
    ultimoLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimoColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Verificar se há dados
    If ultimoLinha < 2 Then
        MsgBox "Nenhum dado encontrado na planilha!", vbExclamation
        Exit Sub
    End If
    
    ' Redimensionar array para armazenar dados (incluindo cabeçalhos)
    ReDim arrDados(1 To ultimoLinha, 1 To ultimoColuna)
    
    ' Armazenar dados da planilha no array
    For i = 1 To ultimoLinha
        For j = 1 To ultimoColuna
            arrDados(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    nomeArquivo = "dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & _
                  Application.WorksheetFunction.RandBetween(1000, 9999)
    
    ' Definir caminho de salvamento (mesma pasta do workbook atual)
    caminhoSalvar = ThisWorkbook.Path & "\" & nomeArquivo & ".txt"
    
    ' Salvar array em arquivo de texto
    Call SalvarArrayEmArquivo(arrDados, caminhoSalvar, ultimoLinha, ultimoColuna)
    
    MsgBox "Dados salvos com sucesso!" & vbCrLf & _
           "Local: " & caminhoSalvar, vbInformation
    
    ' Liberar variáveis
    Erase arrDados
    Set ws = Nothing
End Sub

Sub SalvarArrayEmArquivo(arr As Variant, caminhoArquivo As String, linhas As Long, colunas As Long)
    Dim fileNum As Integer
    Dim i As Long, j As Long
    Dim linhaTexto As String
    
    ' Obter número de arquivo disponível
    fileNum = FreeFile
    
    ' Abrir arquivo para escrita
    Open caminhoArquivo For Output As #fileNum
    
    ' Escrever cada linha do array no arquivo
    For i = 1 To linhas
        linhaTexto = ""
        
        For j = 1 To colunas
            ' Adicionar valor ao texto da linha
            If Not IsEmpty(arr(i, j)) Then
                linhaTexto = linhaTexto & CStr(arr(i, j))
            End If
            
            ' Adicionar delimitador (vírgula) entre as colunas, exceto na última
            If j < colunas Then
                linhaTexto = linhaTexto & ","
            End If
        Next j
        
        ' Escrever linha no arquivo
        Print #fileNum, linhaTexto
    Next i
    
    ' Fechar arquivo
    Close #fileNum
End Sub

' Código para executar automaticamente quando a planilha for aberta
Private Sub Workbook_Open()
    ' Descomente a linha abaixo se quiser executar automaticamente ao abrir
    ' SalvarArrayComNomeAleatorio
End Sub