public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogActionDetails: Hashable, Sendable, JSON.Coded {
        indirect case removeAction(Dropbox.TeamLogActionDetailsRemoveAction)
        indirect case teamInviteDetails(Dropbox.TeamLogActionDetailsTeamInviteDetails)
        indirect case teamJoinDetails(Dropbox.TeamLogActionDetailsTeamJoinDetails)
        case other(JSON)
    }
}

extension Dropbox.TeamLogActionDetails {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team_join_details") { return .teamJoinDetails(try Dropbox.TeamLogActionDetailsTeamJoinDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove_action") { return .removeAction(try Dropbox.TeamLogActionDetailsRemoveAction.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_invite_details") { return .teamInviteDetails(try Dropbox.TeamLogActionDetailsTeamInviteDetails.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .removeAction(let value): try Dropbox.TeamLogActionDetailsRemoveAction.coder.json(value)
                case .teamInviteDetails(let value): try Dropbox.TeamLogActionDetailsTeamInviteDetails.coder.json(value)
                case .teamJoinDetails(let value): try Dropbox.TeamLogActionDetailsTeamJoinDetails.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
