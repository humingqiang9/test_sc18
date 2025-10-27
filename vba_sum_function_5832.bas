' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative version that can handle multiple ranges
Function SumMultipleRanges(ParamArray ranges() As Variant) As Double
    Dim total As Double
    Dim i As Integer
    Dim rng As Range
    
    total = 0
    
    For i = LBound(ranges) To UBound(ranges)
        Set rng = ranges(i)
        total = total + Application.WorksheetFunction.Sum(rng)
    Next i
    
    SumMultipleRanges = total
End Function

' Sub procedure to demonstrate usage
Sub ExampleUsage()
    ' Example of how to use the SumCells function
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of A1:A10 is: " & result
End Sub