public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamUserDeleteResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamUserDeleteResultSuccess)
        indirect case invalidUser(Dropbox.TeamUserDeleteResultInvalidUser)
        case other(JSON)
    }
}

extension Dropbox.TeamUserDeleteResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamUserDeleteResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_user") { return .invalidUser(try Dropbox.TeamUserDeleteResultInvalidUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamUserDeleteResultSuccess.coder.json(value)
                case .invalidUser(let value): try Dropbox.TeamUserDeleteResultInvalidUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
