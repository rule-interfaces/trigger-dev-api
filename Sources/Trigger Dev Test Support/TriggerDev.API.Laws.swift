public import Trigger_Dev

extension TriggerDev.API {
    public enum Laws {}
}

extension TriggerDev.API.Laws {
    public static func reads(_ call: TriggerDev.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: TriggerDev.API.router)
    }
}
