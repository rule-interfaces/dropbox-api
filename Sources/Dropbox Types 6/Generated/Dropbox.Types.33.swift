public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogFedHandshakeAction: Hashable, Sendable, JSON.Coded {
        indirect case acceptedInvite(Dropbox.TeamLogFedHandshakeActionAcceptedInvite)
        indirect case canceledInvite(Dropbox.TeamLogFedHandshakeActionCanceledInvite)
        indirect case inviteExpired(Dropbox.TeamLogFedHandshakeActionInviteExpired)
        indirect case invited(Dropbox.TeamLogFedHandshakeActionInvited)
        indirect case rejectedInvite(Dropbox.TeamLogFedHandshakeActionRejectedInvite)
        indirect case removedTeam(Dropbox.TeamLogFedHandshakeActionRemovedTeam)
        case other(JSON)
    }
}

extension Dropbox.TeamLogFedHandshakeAction {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("accepted_invite") { return .acceptedInvite(try Dropbox.TeamLogFedHandshakeActionAcceptedInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("canceled_invite") { return .canceledInvite(try Dropbox.TeamLogFedHandshakeActionCanceledInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_expired") { return .inviteExpired(try Dropbox.TeamLogFedHandshakeActionInviteExpired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invited") { return .invited(try Dropbox.TeamLogFedHandshakeActionInvited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("rejected_invite") { return .rejectedInvite(try Dropbox.TeamLogFedHandshakeActionRejectedInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("removed_team") { return .removedTeam(try Dropbox.TeamLogFedHandshakeActionRemovedTeam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .acceptedInvite(let value): try Dropbox.TeamLogFedHandshakeActionAcceptedInvite.coder.json(value)
                case .canceledInvite(let value): try Dropbox.TeamLogFedHandshakeActionCanceledInvite.coder.json(value)
                case .inviteExpired(let value): try Dropbox.TeamLogFedHandshakeActionInviteExpired.coder.json(value)
                case .invited(let value): try Dropbox.TeamLogFedHandshakeActionInvited.coder.json(value)
                case .rejectedInvite(let value): try Dropbox.TeamLogFedHandshakeActionRejectedInvite.coder.json(value)
                case .removedTeam(let value): try Dropbox.TeamLogFedHandshakeActionRemovedTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
