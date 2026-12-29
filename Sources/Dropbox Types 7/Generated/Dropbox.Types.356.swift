public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesFileLockingPolicyState: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamPoliciesFileLockingPolicyStateDisabled)
        indirect case enabled(Dropbox.TeamPoliciesFileLockingPolicyStateEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesFileLockingPolicyState {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamPoliciesFileLockingPolicyStateDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamPoliciesFileLockingPolicyStateEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamPoliciesFileLockingPolicyStateDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamPoliciesFileLockingPolicyStateEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
