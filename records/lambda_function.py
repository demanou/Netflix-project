import json
import os
import boto3

TABLE_NAME = os.environ["TABLE_NAME"]
dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(TABLE_NAME)

def response(status_code, body):
    return {
        "statusCode": status_code,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(body)
    }

def lambda_handler(event, context):
    method = event["httpMethod"]
    try:
        if method == "GET":
            item_id = event["queryStringParameters"]["id"]
            result = table.get_item(
                Key={
                    "id": item_id
                }
            )
            item = result.get("Item")
            return response(200, item)
        elif method == "POST":
            body = json.loads(event["body"])
            table.put_item(
                Item={
                    "id": body["id"],
                    "name": body["name"],
                    "description": body.get("description", "")
                }
            )
            return response(
                200,
                {
                    "message": "Record saved successfully"
                }
            )
        return response(
            405,
            {
                "message": "Method Not Allowed"
            }
        )
    except Exception as e:
        return response(
            500,
            {
                "error": str(e)
            }
        )
