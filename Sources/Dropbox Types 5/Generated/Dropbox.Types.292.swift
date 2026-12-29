public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminEmailRemindersPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogAdminEmailRemindersPolicyDefault)
        indirect case disabled(Dropbox.TeamLogAdminEmailRemindersPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogAdminEmailRemindersPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminEmailRemindersPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogAdminEmailRemindersPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogAdminEmailRemindersPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogAdminEmailRemindersPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogAdminEmailRemindersPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogAdminEmailRemindersPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogAdminEmailRemindersPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
