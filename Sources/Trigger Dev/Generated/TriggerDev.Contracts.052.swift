public import Coder
public import IETF_RFC_3339
public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Query: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var query: TriggerDev.Path.V1.Query { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Query {
    public func execute(
        query: String,
        scope: TriggerDevContracts.API.V1.Query.Request.Execute.Scope? = nil,
        period: String? = nil,
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        format: TriggerDevContracts.API.V1.Query.Request.Execute.Format? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDev.ExecuteQueryResponse {
        try await self.contract.v1.query.execute(TriggerDevContracts.API.V1.Query.Request.Execute(query: query, scope: scope, period: period, from: from, to: to, format: format))
    }
}
