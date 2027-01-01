import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension `Trigger Dev`.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension `Trigger Dev`.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = `Trigger Dev`.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> `Trigger Dev`.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: `Trigger Dev`.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try `Trigger Dev`.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code, reason: explanation?.error)
    }

    public func serialize(_ output: `Trigger Dev`.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        let text: [Byte]
        do throws(JSON.Error) {
            text = try `Trigger Dev`.Failure.Explanation.coder.serialize(.init(error: reason, details: code.map { [.init(code: $0)] }))
        } catch {
            throw .unprintable
        }
        buffer.content = text
    }
}

extension `Trigger Dev`.Failure.Refusal: Swift.Equatable {}
extension `Trigger Dev`.Failure.Refusal: Swift.Hashable {}
