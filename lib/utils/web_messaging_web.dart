import 'dart:js_interop';
import 'dart:convert';

@JS('window.postMessage')
external void _postMessage(JSAny? message, JSAny? targetOrigin);

void broadcastFocusEvent(String type, {int? duration}) {
  final Map<String, dynamic> data = {'type': type};
  if (duration != null) {
    data['duration'] = duration;
  }
  _postMessage(json.encode(data).toJS, '*'.toJS);
}
