import json
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def lambda_handler(event, context):
    """
    AWS Lambda handler that expects 'name', 'sex', 'relationship_status', and 'school'
    in the incoming event (e.g., from API Gateway or direct invocation).
    Returns the data on success or an error message on failure.
    """
    # Determine if the event is a direct JSON object or wrapped by API Gateway
    # For API Gateway REST API, the body is under 'body' and is a string.
    # For HTTP API or direct invocations, it may be the full payload.
    
    try:
        # Handle API Gateway proxy integration (event body as string)
        if 'body' in event:
            body = json.loads(event['body']) if isinstance(event['body'], str) else event['body']
        else:
            body = event  # Assume event is the payload itself
        
        # Extract required fields
        name = body.get('name')
        sex = body.get('sex')
        relationship_status = body.get('relationship_status')
        school = body.get('school')
        
        # Check for missing fields
        missing = []
        if name is None:
            missing.append('name')
        if sex is None:
            missing.append('sex')
        if relationship_status is None:
            missing.append('relationship_status')
        if school is None:
            missing.append('school')
        
        if missing:
            error_msg = f"Missing required fields: {', '.join(missing)}"
            logger.warning(error_msg)
            return {
                'statusCode': 400,
                'headers': {'Content-Type': 'application/json'},
                'body': json.dumps({'error': error_msg})
            }
        
        # Success: return the collected data
        response_data = {
            'name': name,
            'sex': sex,
            'relationship_status': relationship_status,
            'school': school,
            'message': 'Data received successfully'
        }
        logger.info(f"Received data: {response_data}")
        
        return {
            'statusCode': 200,
            'headers': {'Content-Type': 'application/json'},
            'body': json.dumps(response_data)
        }
    
    except json.JSONDecodeError:
        logger.error("Invalid JSON in request body")
        return {
            'statusCode': 400,
            'headers': {'Content-Type': 'application/json'},
            'body': json.dumps({'error': 'Invalid JSON format'})
        }
    except Exception as e:
        logger.error(f"Unexpected error: {str(e)}")
        return {
            'statusCode': 500,
            'headers': {'Content-Type': 'application/json'},
            'body': json.dumps({'error': 'Internal server error'})
        }