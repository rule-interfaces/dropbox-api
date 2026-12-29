public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSendExternalSharingPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogSendExternalSharingPolicyDefault)
        indirect case disabled(Dropbox.TeamLogSendExternalSharingPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogSendExternalSharingPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSendExternalSharingPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogSendExternalSharingPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogSendExternalSharingPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogSendExternalSharingPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogSendExternalSharingPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogSendExternalSharingPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogSendExternalSharingPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
