public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Queue {
    public struct Concurrency: Sendable {
        package let contract: TriggerDevContracts.API
        package let queueParam: String
    }
}

extension TriggerDev.Path.V1.Queue {
    public var concurrency: TriggerDev.Path.V1.Queue.Concurrency { .init(contract: contract, queueParam: queueParam) }
}
