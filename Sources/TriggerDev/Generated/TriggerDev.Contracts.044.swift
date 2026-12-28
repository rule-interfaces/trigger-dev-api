public import TriggerDev_Types

extension TriggerDev {
    public struct Path: Sendable {
        package let contract: TriggerDevContracts.API

        public init(_ api: TriggerDevContracts.API) { contract = api }
    }
}
