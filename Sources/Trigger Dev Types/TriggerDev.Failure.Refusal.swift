import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension TriggerDev.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension TriggerDev.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = TriggerDev.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> TriggerDev.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: TriggerDev.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try TriggerDev.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code, reason: explanation?.error)
    }

    public func serialize(_ output: TriggerDev.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try TriggerDev.Failure.Explanation.coder.serialize(.init(error: reason, details: code.map { [.init(code: $0)] }), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension TriggerDev.Failure.Refusal: Swift.Equatable {}
extension TriggerDev.Failure.Refusal: Swift.Hashable {}
