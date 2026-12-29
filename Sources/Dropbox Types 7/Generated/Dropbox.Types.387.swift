public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSignExternalSharingPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogSignExternalSharingPolicyDefault)
        indirect case disabled(Dropbox.TeamLogSignExternalSharingPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogSignExternalSharingPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSignExternalSharingPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogSignExternalSharingPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogSignExternalSharingPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogSignExternalSharingPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogSignExternalSharingPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogSignExternalSharingPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogSignExternalSharingPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
