public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamResendSecondaryEmailResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamResendSecondaryEmailResultSuccess)
        indirect case notPending(Dropbox.TeamResendSecondaryEmailResultNotPending)
        indirect case rateLimited(Dropbox.TeamResendSecondaryEmailResultRateLimited)
        case other(JSON)
    }
}

extension Dropbox.TeamResendSecondaryEmailResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamResendSecondaryEmailResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_pending") { return .notPending(try Dropbox.TeamResendSecondaryEmailResultNotPending.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("rate_limited") { return .rateLimited(try Dropbox.TeamResendSecondaryEmailResultRateLimited.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamResendSecondaryEmailResultSuccess.coder.json(value)
                case .notPending(let value): try Dropbox.TeamResendSecondaryEmailResultNotPending.coder.json(value)
                case .rateLimited(let value): try Dropbox.TeamResendSecondaryEmailResultRateLimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
