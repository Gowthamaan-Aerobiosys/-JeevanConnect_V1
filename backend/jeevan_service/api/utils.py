def create_response(status=True, data=None, message=None, status_code=200):
    response = {
        'status': status,
        'data': data or {}
    }
    if message:
        response['message'] = message
    return response