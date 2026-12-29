public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamCustomQuotaResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamCustomQuotaResultSuccess)
        indirect case invalidUser(Dropbox.TeamCustomQuotaResultInvalidUser)
        case other(JSON)
    }
}

extension Dropbox.TeamCustomQuotaResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamCustomQuotaResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_user") { return .invalidUser(try Dropbox.TeamCustomQuotaResultInvalidUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamCustomQuotaResultSuccess.coder.json(value)
                case .invalidUser(let value): try Dropbox.TeamCustomQuotaResultInvalidUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
