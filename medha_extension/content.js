// This script is injected into the Medha Web App (localhost/production)
// It acts as a bridge between the Flutter app and the Extension Background Worker.

window.addEventListener("message", (event) => {
  // We only accept messages from ourselves
  if (event.source !== window) return;

  if (event.data && event.data.type === "MEDHA_FOCUS_START") {
    console.log("[Medha Extension] Intercepted Focus Start event!");
    chrome.runtime.sendMessage({
      type: "START_SESSION",
      duration: event.data.duration
    });
  }

  if (event.data && event.data.type === "MEDHA_FOCUS_END") {
    console.log("[Medha Extension] Intercepted Focus End event!");
    chrome.runtime.sendMessage({
      type: "END_SESSION"
    });
  }
});

// Let the web app know the extension is installed
window.postMessage({ type: "MEDHA_EXTENSION_READY" }, "*");
