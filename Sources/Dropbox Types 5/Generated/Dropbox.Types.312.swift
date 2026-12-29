public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogEnforceLinkPasswordPolicy: Hashable, Sendable, JSON.Coded {
        indirect case optional(Dropbox.TeamLogEnforceLinkPasswordPolicyOptional)
        indirect case required(Dropbox.TeamLogEnforceLinkPasswordPolicyRequired)
        case other(JSON)
    }
}

extension Dropbox.TeamLogEnforceLinkPasswordPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("optional") { return .optional(try Dropbox.TeamLogEnforceLinkPasswordPolicyOptional.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("required") { return .required(try Dropbox.TeamLogEnforceLinkPasswordPolicyRequired.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .optional(let value): try Dropbox.TeamLogEnforceLinkPasswordPolicyOptional.coder.json(value)
                case .required(let value): try Dropbox.TeamLogEnforceLinkPasswordPolicyRequired.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
