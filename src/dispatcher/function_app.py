import azure.functions as func
import datetime
import json
import logging
import os
from azure.identity import DefaultAzureCredential
from azure.servicebus import ServiceBusClient, ServiceBusMessage

SERVICE_BUS_HOST = os.environ.get("ServiceBusConnection__fullyQualifiedNamespace")
SERVICE_BUS_TOPIC_NAME = os.environ.get("SERVICE_BUS_TOPIC_NAME")

if not SERVICE_BUS_HOST:
    raise ValueError("La variable ServiceBusConnection__fullyQualifiedNamespace no está definida.")

credential = DefaultAzureCredential()
sb_client = ServiceBusClient(SERVICE_BUS_HOST, credential)

app = func.FunctionApp()

@app.event_grid_trigger(arg_name="event")
def dispatcher(event: func.EventGridEvent):

    data = event.get_json()
    
    blob_uri = data.get('url')
    name = data.get('url').split('/')[-1]
    size = data.get('contentLength')

    data = {
        'blob_uri' : blob_uri,
        'name' : name,
        'size': size
    }
    
    json_data = json.dumps(data, ensure_ascii=False)
    logging.info(f'Working on file {blob_uri} | Size: {size}')
    message_properties = {"FileSize": size}

    with sb_client.get_topic_sender(topic_name=SERVICE_BUS_TOPIC_NAME) as sender:
        message = ServiceBusMessage(
            json_data, 
            content_type="application/json",
            session_id=datetime.datetime.now().strftime('%Y%m%d_%H%M')
        )
        message.application_properties = message_properties
        sender.send_messages(message)
        logging.info("Message sent successfully")