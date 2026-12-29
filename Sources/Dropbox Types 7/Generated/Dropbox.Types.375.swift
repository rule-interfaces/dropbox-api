public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogResellerSupportPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogResellerSupportPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogResellerSupportPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogResellerSupportPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogResellerSupportPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogResellerSupportPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogResellerSupportPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogResellerSupportPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
