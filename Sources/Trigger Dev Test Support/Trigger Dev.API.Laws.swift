public import Trigger_Dev

extension `Trigger Dev`.API {
    public enum Laws {}
}

extension `Trigger Dev`.API.Laws {
    public static func reads(_ call: `Trigger Dev`.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: `Trigger Dev`.API.router)
    }
}
