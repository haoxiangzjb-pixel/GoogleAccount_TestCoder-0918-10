import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object containing information about the trigger
        context: The context object containing runtime information
    
    Returns:
        dict: A response object with statusCode and body
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': json.dumps({
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        })
    }
    
    return response


# Example usage (optional)
if __name__ == "__main__":
    # Simulate a Lambda invocation
    result = lambda_handler({}, {})
    print(json.dumps(result, indent=2))