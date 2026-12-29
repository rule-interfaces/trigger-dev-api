public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Waitpoints: Waitpoints.Interface, Sendable {
        public protocol Interface {
            var tokens: TriggerDevContracts.API.V1.Waitpoints.Tokens { get }
        }
    }
}

extension TriggerDevContracts.API.V1.Waitpoints: HTTP.Interface {}
