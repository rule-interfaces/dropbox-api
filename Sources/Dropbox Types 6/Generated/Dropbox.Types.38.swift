public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogInviteMethod: Hashable, Sendable, JSON.Coded {
        indirect case autoApprove(Dropbox.TeamLogInviteMethodAutoApprove)
        indirect case inviteLink(Dropbox.TeamLogInviteMethodInviteLink)
        indirect case memberInvite(Dropbox.TeamLogInviteMethodMemberInvite)
        indirect case movedFromAnotherTeam(Dropbox.TeamLogInviteMethodMovedFromAnotherTeam)
        case other(JSON)
    }
}

extension Dropbox.TeamLogInviteMethod {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("auto_approve") { return .autoApprove(try Dropbox.TeamLogInviteMethodAutoApprove.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_link") { return .inviteLink(try Dropbox.TeamLogInviteMethodInviteLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_invite") { return .memberInvite(try Dropbox.TeamLogInviteMethodMemberInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("moved_from_another_team") { return .movedFromAnotherTeam(try Dropbox.TeamLogInviteMethodMovedFromAnotherTeam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoApprove(let value): try Dropbox.TeamLogInviteMethodAutoApprove.coder.json(value)
                case .inviteLink(let value): try Dropbox.TeamLogInviteMethodInviteLink.coder.json(value)
                case .memberInvite(let value): try Dropbox.TeamLogInviteMethodMemberInvite.coder.json(value)
                case .movedFromAnotherTeam(let value): try Dropbox.TeamLogInviteMethodMovedFromAnotherTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
