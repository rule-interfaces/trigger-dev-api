public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var runs: TriggerDevContracts.API.V3.Runs { get }
        }
    }
}

extension TriggerDevContracts.API.V3: HTTP.Interface {}
