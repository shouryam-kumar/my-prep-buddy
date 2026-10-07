// This script is injected into the Medha Web App (localhost/production)
// It acts as a bridge between the Flutter app and the Extension Background Worker.

let sessionPort = null;

window.addEventListener("message", (event) => {
  // We only accept messages from ourselves
  if (event.source !== window) return;

  let data = event.data;
  if (typeof data === 'string') {
    try {
      data = JSON.parse(data);
    } catch (e) {
      return; // Ignore non-JSON strings
    }
  }

  if (data && data.type === "MEDHA_FOCUS_START") {
    console.log("[Medha Extension] Intercepted Focus Start event!");
    
    if (!sessionPort) {
      sessionPort = chrome.runtime.connect({ name: "medha_session" });
      sessionPort.onDisconnect.addListener(() => {
        sessionPort = null;
      });
    }

    chrome.runtime.sendMessage({
      type: "START_SESSION",
      duration: data.duration
    });
  }

  if (data && data.type === "MEDHA_FOCUS_END") {
    console.log("[Medha Extension] Intercepted Focus End event!");
    
    if (sessionPort) {
      sessionPort.disconnect();
      sessionPort = null;
    }

    chrome.runtime.sendMessage({
      type: "END_SESSION"
    });
  }
});

// Let the web app know the extension is installed
window.postMessage({ type: "MEDHA_EXTENSION_READY" }, "*");
