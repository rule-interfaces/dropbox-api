import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Dropbox.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Dropbox.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Dropbox.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Dropbox.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let content = input.content ?? []
        input.content = nil
        guard !content.isEmpty else { return .refused(input.status, code: nil, reason: nil) }
        let json: JSON
        do throws(JSON.Error) {
            json = try JSON.coder.parse(content.span)
        } catch {
            let isText = input.headers[.contentType].contains { $0.text.hasPrefix("text/plain") }
            return .refused(input.status, code: nil, reason: isText ? String(decoding: content.map(\.bitPattern), as: UTF8.self) : nil)
        }
        let explanation = Dropbox.Failure.Explanation(json)
        return .refused(input.status, code: explanation.code, reason: explanation.reason)
    }

    public func serialize(_ output: Dropbox.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try JSON.coder.serialize(Dropbox.Failure.Explanation(code: code, reason: reason).json, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Dropbox.Failure.Refusal: Swift.Equatable {}
extension Dropbox.Failure.Refusal: Swift.Hashable {}
