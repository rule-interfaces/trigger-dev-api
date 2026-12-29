public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TriggerDevContracts.API.V1 { get }
            var v2: TriggerDevContracts.API.V2 { get }
            var v3: TriggerDevContracts.API.V3 { get }
        }
    }
}

extension TriggerDevContracts.API: HTTP.Interface {}
