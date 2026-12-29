public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogReplayAddingPeoplePolicy: Hashable, Sendable, JSON.Coded {
        indirect case anyone(Dropbox.TeamLogReplayAddingPeoplePolicyAnyone)
        indirect case teamAndAllowlist(Dropbox.TeamLogReplayAddingPeoplePolicyTeamAndAllowlist)
        indirect case teamOnly(Dropbox.TeamLogReplayAddingPeoplePolicyTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogReplayAddingPeoplePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("anyone") { return .anyone(try Dropbox.TeamLogReplayAddingPeoplePolicyAnyone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_allowlist") { return .teamAndAllowlist(try Dropbox.TeamLogReplayAddingPeoplePolicyTeamAndAllowlist.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamLogReplayAddingPeoplePolicyTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anyone(let value): try Dropbox.TeamLogReplayAddingPeoplePolicyAnyone.coder.json(value)
                case .teamAndAllowlist(let value): try Dropbox.TeamLogReplayAddingPeoplePolicyTeamAndAllowlist.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamLogReplayAddingPeoplePolicyTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
