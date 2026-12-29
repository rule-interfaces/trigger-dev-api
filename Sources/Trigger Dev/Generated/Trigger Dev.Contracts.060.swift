public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Tasks: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var tasks: `Trigger Dev`.Path.V1.Tasks { .init(contract: contract) }
}
