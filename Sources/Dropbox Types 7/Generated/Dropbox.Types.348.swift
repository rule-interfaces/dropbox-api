public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogReplayLinkAccess: Hashable, Sendable, JSON.Coded {
        indirect case anyoneLoggedIn(Dropbox.TeamLogReplayLinkAccessAnyoneLoggedIn)
        indirect case noLoginRequired(Dropbox.TeamLogReplayLinkAccessNoLoginRequired)
        indirect case teamAndApproved(Dropbox.TeamLogReplayLinkAccessTeamAndApproved)
        indirect case teamOnly(Dropbox.TeamLogReplayLinkAccessTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogReplayLinkAccess {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("anyone_logged_in") { return .anyoneLoggedIn(try Dropbox.TeamLogReplayLinkAccessAnyoneLoggedIn.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_login_required") { return .noLoginRequired(try Dropbox.TeamLogReplayLinkAccessNoLoginRequired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_approved") { return .teamAndApproved(try Dropbox.TeamLogReplayLinkAccessTeamAndApproved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamLogReplayLinkAccessTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anyoneLoggedIn(let value): try Dropbox.TeamLogReplayLinkAccessAnyoneLoggedIn.coder.json(value)
                case .noLoginRequired(let value): try Dropbox.TeamLogReplayLinkAccessNoLoginRequired.coder.json(value)
                case .teamAndApproved(let value): try Dropbox.TeamLogReplayLinkAccessTeamAndApproved.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamLogReplayLinkAccessTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
