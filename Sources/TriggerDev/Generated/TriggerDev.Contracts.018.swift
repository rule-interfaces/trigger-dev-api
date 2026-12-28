public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var runs: TriggerDevContracts.API.V1.Projects.Runs { get }
            var envvars: TriggerDevContracts.API.V1.Projects.Envvars { get }
        }
    }
}

extension TriggerDevContracts.API.V1.Projects: HTTP.Interface {}
