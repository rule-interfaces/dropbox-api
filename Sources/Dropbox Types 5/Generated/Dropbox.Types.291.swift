public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAccountCapturePolicy: Hashable, Sendable, JSON.Coded {
        indirect case allUsers(Dropbox.TeamLogAccountCapturePolicyAllUsers)
        indirect case disabled(Dropbox.TeamLogAccountCapturePolicyDisabled)
        indirect case invitedUsers(Dropbox.TeamLogAccountCapturePolicyInvitedUsers)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAccountCapturePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("all_users") { return .allUsers(try Dropbox.TeamLogAccountCapturePolicyAllUsers.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogAccountCapturePolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invited_users") { return .invitedUsers(try Dropbox.TeamLogAccountCapturePolicyInvitedUsers.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allUsers(let value): try Dropbox.TeamLogAccountCapturePolicyAllUsers.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogAccountCapturePolicyDisabled.coder.json(value)
                case .invitedUsers(let value): try Dropbox.TeamLogAccountCapturePolicyInvitedUsers.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
