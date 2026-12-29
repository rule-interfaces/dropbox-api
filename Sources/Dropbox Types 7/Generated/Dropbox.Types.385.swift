public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogShowcaseEnabledPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogShowcaseEnabledPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogShowcaseEnabledPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogShowcaseEnabledPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogShowcaseEnabledPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogShowcaseEnabledPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogShowcaseEnabledPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogShowcaseEnabledPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
