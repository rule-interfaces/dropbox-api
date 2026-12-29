public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamRemoveCustomQuotaResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamRemoveCustomQuotaResultSuccess)
        indirect case invalidUser(Dropbox.TeamRemoveCustomQuotaResultInvalidUser)
        case other(JSON)
    }
}

extension Dropbox.TeamRemoveCustomQuotaResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamRemoveCustomQuotaResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_user") { return .invalidUser(try Dropbox.TeamRemoveCustomQuotaResultInvalidUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamRemoveCustomQuotaResultSuccess.coder.json(value)
                case .invalidUser(let value): try Dropbox.TeamRemoveCustomQuotaResultInvalidUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
