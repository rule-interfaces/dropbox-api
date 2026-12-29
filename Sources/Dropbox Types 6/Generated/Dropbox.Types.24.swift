public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogIntegrationPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogIntegrationPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogIntegrationPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogIntegrationPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogIntegrationPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogIntegrationPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogIntegrationPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogIntegrationPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
