import json
import boto3
import os

glue = boto3.client("glue")
GLUE_JOB_NAME = os.environ["GLUE_JOB_NAME"]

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
        result = glue.start_job_run(
            JobName=GLUE_JOB_NAME
        )
        return response(
            200,
            {
                "message": "Glue Job Started",
                "jobName": GLUE_JOB_NAME,
                "jobRunId": result["JobRunId"]
            }
        )
    except Exception as e:
        return response(
            500,
            {
                "error": str(e)
            }
        )
