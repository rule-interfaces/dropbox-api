public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamUserResendResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamUserResendResultSuccess)
        indirect case invalidUser(Dropbox.TeamUserResendResultInvalidUser)
        case other(JSON)
    }
}

extension Dropbox.TeamUserResendResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamUserResendResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_user") { return .invalidUser(try Dropbox.TeamUserResendResultInvalidUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamUserResendResultSuccess.coder.json(value)
                case .invalidUser(let value): try Dropbox.TeamUserResendResultInvalidUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
