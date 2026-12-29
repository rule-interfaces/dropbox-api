public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMicrosoftLoginPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogMicrosoftLoginPolicyDefault)
        indirect case disabled(Dropbox.TeamLogMicrosoftLoginPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogMicrosoftLoginPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMicrosoftLoginPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogMicrosoftLoginPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogMicrosoftLoginPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogMicrosoftLoginPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogMicrosoftLoginPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogMicrosoftLoginPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogMicrosoftLoginPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
