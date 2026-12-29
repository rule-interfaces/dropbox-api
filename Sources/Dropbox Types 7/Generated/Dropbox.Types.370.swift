public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPasskeyLoginPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogPasskeyLoginPolicyDefault)
        indirect case disabled(Dropbox.TeamLogPasskeyLoginPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogPasskeyLoginPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPasskeyLoginPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogPasskeyLoginPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogPasskeyLoginPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogPasskeyLoginPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogPasskeyLoginPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogPasskeyLoginPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogPasskeyLoginPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
