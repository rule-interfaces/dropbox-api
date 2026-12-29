public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesPasswordStrengthPolicy: Hashable, Sendable, JSON.Coded {
        indirect case minimalRequirements(Dropbox.TeamPoliciesPasswordStrengthPolicyMinimalRequirements)
        indirect case moderatePassword(Dropbox.TeamPoliciesPasswordStrengthPolicyModeratePassword)
        indirect case strongPassword(Dropbox.TeamPoliciesPasswordStrengthPolicyStrongPassword)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesPasswordStrengthPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("minimal_requirements") {
                    return .minimalRequirements(try Dropbox.TeamPoliciesPasswordStrengthPolicyMinimalRequirements.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("moderate_password") { return .moderatePassword(try Dropbox.TeamPoliciesPasswordStrengthPolicyModeratePassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("strong_password") { return .strongPassword(try Dropbox.TeamPoliciesPasswordStrengthPolicyStrongPassword.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .minimalRequirements(let value): try Dropbox.TeamPoliciesPasswordStrengthPolicyMinimalRequirements.coder.json(value)
                case .moderatePassword(let value): try Dropbox.TeamPoliciesPasswordStrengthPolicyModeratePassword.coder.json(value)
                case .strongPassword(let value): try Dropbox.TeamPoliciesPasswordStrengthPolicyStrongPassword.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
