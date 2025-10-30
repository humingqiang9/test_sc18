import random
import string
import os

# VBA code content
vba_code = '''Sub FillCellsUsingLoops()
    ' Declare variables
    Dim i As Integer, j As Integer
    
    ' Loop through rows 1 to 10
    For i = 1 To 10
        ' Loop through columns 1 to 5 (A to E)
        For j = 1 To 5
            ' Fill cells with a pattern: "Row-Col" format
            Cells(i, j).Value = "R" & i & "C" & j
        Next j
    Next i
    
    ' Optional: Add some formatting
    With Range("A1:E10")
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200)
    End With
    
    MsgBox "Cells filled successfully using loops!"
End Sub

' Alternative example with more complex patterns
Sub FillCellsWithPatterns()
    Dim i As Integer, j As Integer
    Dim value As String
    
    ' Fill a multiplication table
    For i = 1 To 10
        For j = 1 To 10
            Cells(i + 1, j).Value = i * j  ' Skip first row, start from row 2
        Next j
    Next i
    
    ' Label the headers
    For i = 1 To 10
        Cells(1, i).Value = "Col " & i
        Cells(i + 1, 11).Value = "Row " & i
    Next i
    
    MsgBox "Multiplication table created!"
End Sub
'''

# Generate a random name for the VBA file
def generate_random_filename():
    # Create a random string of 10 characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

# Generate random filename
random_filename = generate_random_filename()
full_path = os.path.join("/workspace", random_filename)

# Write the VBA code to the randomly named file
with open(full_path, 'w') as file:
    file.write(vba_code)

print(f"VBA code saved to: {full_path}")
print(f"Random filename: {random_filename}")