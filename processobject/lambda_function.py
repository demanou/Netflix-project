import json
import os
import uuid
import boto3

s3 = boto3.client("s3")
BUCKET_NAME = os.environ["BUCKET_NAME"]

def response(status_code, body):
    return {
        "statusCode": status_code,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(body)
    }

def lambda_handler(event, context):
    try:
        body = json.loads(event["body"])
        file_name = body["fileName"]
        content = body["content"]
        object_key = f"uploads/{uuid.uuid4()}-{file_name}"
        s3.put_object(
            Bucket=BUCKET_NAME,
            Key=object_key,
            Body=content.encode("utf-8")
        )
        return response(
            200,
            {
                "message": "Object uploaded",
                "bucket": BUCKET_NAME,
                "objectKey": object_key
            }
        )
    except Exception as e:
        return response(
            500,
            {
                "error": str(e)
            }
        )
