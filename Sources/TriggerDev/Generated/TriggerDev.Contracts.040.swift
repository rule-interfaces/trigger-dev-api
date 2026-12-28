public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var runs: TriggerDevContracts.API.V2.Runs { get }
        }
    }
}

extension TriggerDevContracts.API.V2: HTTP.Interface {}
