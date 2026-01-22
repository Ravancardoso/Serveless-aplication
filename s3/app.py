import json

def lambda_handler(event, context):
    print("Evento recebido do S3:")
    print(json.dumps(event, indent=2))

    # Informações básicas do objeto
    record = event["Records"][0]
    bucket_name = record["s3"]["bucket"]["name"]
    object_key = record["s3"]["object"]["key"]

    print(f"Arquivo recebido: {object_key} no bucket {bucket_name}")

    return {
        "statusCode": 200,
        "body": "S3 event processed successfully"
    }
