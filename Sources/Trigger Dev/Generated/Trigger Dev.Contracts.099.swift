public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Queue {
    public struct Concurrency: Sendable {
        package let contract: TriggerDevContracts.API
        package let queueParam: String
    }
}

extension `Trigger Dev`.Path.V1.Queue {
    public var concurrency: `Trigger Dev`.Path.V1.Queue.Concurrency { .init(contract: contract, queueParam: queueParam) }
}
