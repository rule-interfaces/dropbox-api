public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPassPolicy: Hashable, Sendable, JSON.Coded {
        indirect case allow(Dropbox.TeamLogPassPolicyAllow)
        indirect case disabled(Dropbox.TeamLogPassPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogPassPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPassPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allow") { return .allow(try Dropbox.TeamLogPassPolicyAllow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogPassPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogPassPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allow(let value): try Dropbox.TeamLogPassPolicyAllow.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogPassPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogPassPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
