' VBA Macro to Format Excel Sheet and Save to Randomly Named File
Option Explicit

Sub FormatAndSaveExcel()
    Dim ws As Worksheet
    Dim randomFileName As String
    Dim savePath As String
    Dim fso As Object
    Dim fileNum As Integer
    
    ' Set the worksheet (you can modify this to target a specific sheet)
    Set ws = ThisWorkbook.ActiveSheet
    
    ' Format the worksheet
    Call FormatWorksheet(ws)
    
    ' Generate random filename
    randomFileName = "FormattedSheet_" & GetRandomString(8) & ".vba"
    
    ' Set save path (same directory as this workbook)
    savePath = ThisWorkbook.Path & "\" & randomFileName
    
    ' Save the macro code to the randomly named file
    Call SaveMacroToFile(savePath)
    
    MsgBox "Worksheet formatted and saved to: " & vbCrLf & savePath, vbInformation
End Sub

Sub FormatWorksheet(ws As Worksheet)
    ' Format headers
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 0
    End With
    
    ' Format data rows with alternating colors
    Dim lastRow As Long
    Dim lastCol As Long
    Dim i As Long
    
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(217, 225, 242)
        End If
    Next i
    
    ' Freeze panes below header
    ws.Range("A2").Select
    ActiveWindow.FreezePanes = True
    
    ' Autofilter on header row
    ws.Range("A1").AutoFilter
    
    ' Apply number formatting to numeric columns
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And Not IsEmpty(cell.Value) Then
            cell.NumberFormat = "#,##0.00"
        End If
    Next cell
End Sub

Function GetRandomString(length As Integer) As String
    Dim characters As String
    Dim result As String
    Dim i As Integer
    
    characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    
    Randomize
    For i = 1 To length
        result = result & Mid(characters, Int(Len(characters) * Rnd + 1), 1)
    Next i
    
    GetRandomString = result
End Function

Sub SaveMacroToFile(filePath As String)
    Dim vbComp As Object
    Dim codeMod As Object
    Dim lineNum As Long
    Dim totalLines As Long
    Dim codeLine As String
    Dim fso As Object
    Dim fileNum As Integer
    
    ' Get the active workbook's VB component
    Set vbComp = ThisWorkbook.VBProject.VBComponents("Module1")
    
    ' Create FileSystemObject
    Set fso = CreateObject("Scripting.FileSystemObject")
    
    ' Open file for output
    fileNum = FreeFile
    Open filePath For Output As #fileNum
    
    ' Write VBA module header
    Print #fileNum, "Attribute VB_Name = ""FormattedSheetMacro"""
    Print #fileNum, "Option Explicit"
    Print #fileNum, ""
    
    ' Copy all lines from the module
    Set codeMod = vbComp.CodeModule
    totalLines = codeMod.CountOfLines
    
    For lineNum = 1 To totalLines
        codeLine = codeMod.Lines(lineNum, 1)
        Print #fileNum, codeLine
    Next lineNum
    
    Close #fileNum
    
    Set fso = Nothing
End Sub