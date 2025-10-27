' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in columns with currency or number formatting where appropriate
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Check if it looks like a currency value (positive number)
            If cell.Value > 1000 Then
                cell.NumberFormat = "$#,##0.00"
            ElseIf InStr(cell.Text, ".") > 0 Then
                ' Format as number with 2 decimal places
                cell.NumberFormat = "#,##0.00"
            Else
                ' Format as whole number
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    ' Add a title at the top of the sheet
    ws.Range("A1").Select
    ws.Range("A1").Activate
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub

' Optional: Auto-run the formatting when the workbook opens
Private Sub Workbook_Open()
    ' Uncomment the next line if you want the formatting to run automatically when the workbook opens
    ' Call FormatExcelSheet
End Sub