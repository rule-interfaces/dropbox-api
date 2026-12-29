public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesEnforceLinkPasswordPolicy: Hashable, Sendable, JSON.Coded {
        indirect case optional(Dropbox.TeamPoliciesEnforceLinkPasswordPolicyOptional)
        indirect case required(Dropbox.TeamPoliciesEnforceLinkPasswordPolicyRequired)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesEnforceLinkPasswordPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("optional") { return .optional(try Dropbox.TeamPoliciesEnforceLinkPasswordPolicyOptional.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("required") { return .required(try Dropbox.TeamPoliciesEnforceLinkPasswordPolicyRequired.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .optional(let value): try Dropbox.TeamPoliciesEnforceLinkPasswordPolicyOptional.coder.json(value)
                case .required(let value): try Dropbox.TeamPoliciesEnforceLinkPasswordPolicyRequired.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
