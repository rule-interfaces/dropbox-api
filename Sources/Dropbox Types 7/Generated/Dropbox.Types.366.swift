public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesPaperEnabledPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamPoliciesPaperEnabledPolicyDisabled)
        indirect case enabled(Dropbox.TeamPoliciesPaperEnabledPolicyEnabled)
        indirect case unspecified(Dropbox.TeamPoliciesPaperEnabledPolicyUnspecified)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesPaperEnabledPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamPoliciesPaperEnabledPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamPoliciesPaperEnabledPolicyEnabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unspecified") { return .unspecified(try Dropbox.TeamPoliciesPaperEnabledPolicyUnspecified.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamPoliciesPaperEnabledPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamPoliciesPaperEnabledPolicyEnabled.coder.json(value)
                case .unspecified(let value): try Dropbox.TeamPoliciesPaperEnabledPolicyUnspecified.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
