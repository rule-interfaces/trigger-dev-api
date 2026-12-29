public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Error: Sendable {
        package let contract: TriggerDevContracts.API
        package let errorId: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func error(_ errorId: String) -> `Trigger Dev`.Path.V1.Error { .init(contract: contract, errorId: errorId) }
}

extension `Trigger Dev`.Path.V1.Error {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject { try await self.contract.v1.errors.get(errorId: self.errorId) }

    public func resolve(resolvedInVersion: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject {
        try await self.contract.v1.errors.resolve(errorId: self.errorId, TriggerDevContracts.API.V1.Errors.Request.Resolve(resolvedInVersion: resolvedInVersion))
    }

    public func ignore(duration: Int64? = nil, occurrenceRate: Double? = nil, totalOccurrences: Int64? = nil, reason: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject {
        try await self.contract.v1.errors.ignore(
            errorId: self.errorId,
            TriggerDevContracts.API.V1.Errors.Request.Ignore(duration: duration, occurrenceRate: occurrenceRate, totalOccurrences: totalOccurrences, reason: reason)
        )
    }

    public func unresolve() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject { try await self.contract.v1.errors.unresolve(errorId: self.errorId) }
}
