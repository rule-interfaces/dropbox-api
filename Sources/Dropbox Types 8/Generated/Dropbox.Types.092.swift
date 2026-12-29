public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamUserAddResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamUserAddResultSuccess)
        indirect case invalidUser(Dropbox.TeamUserAddResultInvalidUser)
        indirect case unverified(Dropbox.TeamUserAddResultUnverified)
        indirect case placeholderUser(Dropbox.TeamUserAddResultPlaceholderUser)
        case other(JSON)
    }
}

extension Dropbox.TeamUserAddResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamUserAddResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_user") { return .invalidUser(try Dropbox.TeamUserAddResultInvalidUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unverified") { return .unverified(try Dropbox.TeamUserAddResultUnverified.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("placeholder_user") { return .placeholderUser(try Dropbox.TeamUserAddResultPlaceholderUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamUserAddResultSuccess.coder.json(value)
                case .invalidUser(let value): try Dropbox.TeamUserAddResultInvalidUser.coder.json(value)
                case .unverified(let value): try Dropbox.TeamUserAddResultUnverified.coder.json(value)
                case .placeholderUser(let value): try Dropbox.TeamUserAddResultPlaceholderUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
