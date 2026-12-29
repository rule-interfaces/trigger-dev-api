public import Coder
public import IETF_RFC_3339
public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Waitpoints {
    public struct Tokens: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Waitpoints {
    public var tokens: `Trigger Dev`.Path.V1.Waitpoints.Tokens { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Waitpoints.Tokens {
    public func list(
        pageSize: Int64? = nil,
        pageAfter: String? = nil,
        pageBefore: String? = nil,
        filterStatus: String? = nil,
        filterIdempotencyKey: String? = nil,
        filterTags: String? = nil,
        filterCreatedAtPeriod: String? = nil,
        filterCreatedAtFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterCreatedAtTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListWaitpointTokensResult {
        try await self.contract.v1.waitpoints.tokens.list(
            TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.ListQuery(
                pageSize: pageSize,
                pageAfter: pageAfter,
                pageBefore: pageBefore,
                filterStatus: filterStatus,
                filterIdempotencyKey: filterIdempotencyKey,
                filterTags: filterTags,
                filterCreatedAtPeriod: filterCreatedAtPeriod,
                filterCreatedAtFrom: filterCreatedAtFrom,
                filterCreatedAtTo: filterCreatedAtTo
            )
        )
    }

    public func create(
        idempotencyKey: String? = nil,
        idempotencyKeyTtl: String? = nil,
        timeout: String? = nil,
        tags: TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create.Tags? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CreateWaitpointTokenResponse {
        try await self.contract.v1.waitpoints.tokens.create(
            TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create(idempotencyKey: idempotencyKey, idempotencyKeyTtl: idempotencyKeyTtl, timeout: timeout, tags: tags)
        )
    }
}
