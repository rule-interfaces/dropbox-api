public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogChangeLinkExpirationPolicy: Hashable, Sendable, JSON.Coded {
        indirect case allowed(Dropbox.TeamLogChangeLinkExpirationPolicyAllowed)
        indirect case notAllowed(Dropbox.TeamLogChangeLinkExpirationPolicyNotAllowed)
        case other(JSON)
    }
}

extension Dropbox.TeamLogChangeLinkExpirationPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allowed") { return .allowed(try Dropbox.TeamLogChangeLinkExpirationPolicyAllowed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_allowed") { return .notAllowed(try Dropbox.TeamLogChangeLinkExpirationPolicyNotAllowed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allowed(let value): try Dropbox.TeamLogChangeLinkExpirationPolicyAllowed.coder.json(value)
                case .notAllowed(let value): try Dropbox.TeamLogChangeLinkExpirationPolicyNotAllowed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
