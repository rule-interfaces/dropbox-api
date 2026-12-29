public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTfaConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case authenticator(Dropbox.TeamLogTfaConfigurationAuthenticator)
        indirect case disabled(Dropbox.TeamLogTfaConfigurationDisabled)
        indirect case enabled(Dropbox.TeamLogTfaConfigurationEnabled)
        indirect case sms(Dropbox.TeamLogTfaConfigurationSms)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTfaConfiguration {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("authenticator") { return .authenticator(try Dropbox.TeamLogTfaConfigurationAuthenticator.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogTfaConfigurationDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogTfaConfigurationEnabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sms") { return .sms(try Dropbox.TeamLogTfaConfigurationSms.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authenticator(let value): try Dropbox.TeamLogTfaConfigurationAuthenticator.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogTfaConfigurationDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogTfaConfigurationEnabled.coder.json(value)
                case .sms(let value): try Dropbox.TeamLogTfaConfigurationSms.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
