public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMemberSendInvitePolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogMemberSendInvitePolicyDisabled)
        indirect case everyone(Dropbox.TeamLogMemberSendInvitePolicyEveryone)
        indirect case specificMembers(Dropbox.TeamLogMemberSendInvitePolicySpecificMembers)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMemberSendInvitePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogMemberSendInvitePolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("everyone") { return .everyone(try Dropbox.TeamLogMemberSendInvitePolicyEveryone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("specific_members") { return .specificMembers(try Dropbox.TeamLogMemberSendInvitePolicySpecificMembers.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogMemberSendInvitePolicyDisabled.coder.json(value)
                case .everyone(let value): try Dropbox.TeamLogMemberSendInvitePolicyEveryone.coder.json(value)
                case .specificMembers(let value): try Dropbox.TeamLogMemberSendInvitePolicySpecificMembers.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
