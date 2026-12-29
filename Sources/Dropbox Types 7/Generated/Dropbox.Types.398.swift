public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesTwoStepVerificationPolicy: Hashable, Sendable, JSON.Coded {
        indirect case requireTfaEnable(Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable)
        indirect case requireTfaDisable(Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesTwoStepVerificationPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("require_tfa_enable") {
                    return .requireTfaEnable(try Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("require_tfa_disable") {
                    return .requireTfaDisable(try Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .requireTfaEnable(let value): try Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable.coder.json(value)
                case .requireTfaDisable(let value): try Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
