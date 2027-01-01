-- Keep the existing relay hidden without sending startup telemetry.
function onLoad()
    self.interactable = false
    self.lock()
    self.tooltip = false
end
