public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogFileCommentNotificationPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogFileCommentNotificationPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogFileCommentNotificationPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogFileCommentNotificationPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogFileCommentNotificationPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogFileCommentNotificationPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogFileCommentNotificationPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogFileCommentNotificationPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
