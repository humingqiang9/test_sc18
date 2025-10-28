def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: Event data passed to the Lambda function
        context: Runtime information of the Lambda function
        
    Returns:
        dict: Response object with success message
    """
    # Create a response object
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        }
    }
    
    return response

# Example usage (this would normally be handled by AWS Lambda infrastructure)
if __name__ == "__main__":
    # Simulate a Lambda invocation
    result = lambda_handler({}, {})
    print(result)