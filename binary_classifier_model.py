import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

def create_random_filename():
    """Generate a random filename for the model."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}_binary_classifier.py"

# Example usage:
if __name__ == "__main__":
    # Create a model with input size of 10 features
    model = BinaryClassifier(input_size=10)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Example forward pass
    sample_input = torch.randn(5, 10)  # Batch of 5 samples with 10 features each
    output = model(sample_input)
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
    
    # Save the model
    torch.save(model.state_dict(), "binary_classifier_weights.pth")
    print("\nModel weights saved to 'binary_classifier_weights.pth'")
    
    # Generate random filename and save the model code
    random_filename = create_random_filename()
    
    # Read the current file content and write it to the new random filename
    with open(__file__, 'r') as source_file:
        source_code = source_file.read()
    
    with open(random_filename, 'w') as dest_file:
        dest_file.write(source_code)
    
    print(f"\nModel code saved to: {random_filename}")