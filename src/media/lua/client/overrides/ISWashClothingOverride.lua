KalchteryWashingFix = KalchteryWashingFix or {}
KalchteryWashingFix.Originals = KalchteryWashingFix.Originals or {}

KalchteryWashingFix.Originals.ISWashClothing_start = KalchteryWashingFix.Originals.ISWashClothing_start or ISWashClothing.start
function ISWashClothing:start()
    KalchteryWashingFix.Originals.ISWashClothing_start(self)

    local waterSource = self.sink

    local isNaturalWater = waterSource:getSquare():getProperties():Is(IsoFlagType.water)
    if isNaturalWater then
        self.character:setVariable("LootPosition", "Low")
    end
end

KalchteryWashingFix.Originals.ISWashClothing_stop = KalchteryWashingFix.Originals.ISWashClothing_stop or ISWashClothing.stop
function ISWashClothing:stop()
    KalchteryWashingFix.Originals.ISWashClothing_stop(self)
    self.character:ClearVariable("LootPosition")
end