const DEFAULT_BLOCKED_SITES = [
  "youtube.com",
  "reddit.com",
  "instagram.com",
  "twitter.com",
  "x.com",
  "facebook.com"
];

async function startFocusSession() {
  console.log("[Medha Background] Starting focus session, applying block rules.");
  
  const rules = DEFAULT_BLOCKED_SITES.map((site, index) => {
    return {
      id: index + 1,
      priority: 1,
      action: {
        type: "redirect",
        redirect: { extensionPath: "/block.html" }
      },
      condition: {
        urlFilter: `||${site}`,
        resourceTypes: ["main_frame"]
      }
    };
  });

  // Remove existing rules first, then add them
  await chrome.declarativeNetRequest.updateDynamicRules({
    removeRuleIds: rules.map(r => r.id),
    addRules: rules
  });
}

async function endFocusSession() {
  console.log("[Medha Background] Ending focus session, clearing rules.");
  
  const ruleIds = DEFAULT_BLOCKED_SITES.map((_, index) => index + 1);
  
  await chrome.declarativeNetRequest.updateDynamicRules({
    removeRuleIds: ruleIds
  });
}

chrome.runtime.onMessage.addListener((message, sender, sendResponse) => {
  if (message.type === "START_SESSION") {
    startFocusSession();
  } else if (message.type === "END_SESSION") {
    endFocusSession();
  }
});

// Clear rules on startup/install just in case
chrome.runtime.onStartup.addListener(endFocusSession);
chrome.runtime.onInstalled.addListener(endFocusSession);
