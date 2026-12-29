public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAppleLoginPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogAppleLoginPolicyDefault)
        indirect case disabled(Dropbox.TeamLogAppleLoginPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogAppleLoginPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAppleLoginPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogAppleLoginPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogAppleLoginPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogAppleLoginPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogAppleLoginPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogAppleLoginPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogAppleLoginPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
