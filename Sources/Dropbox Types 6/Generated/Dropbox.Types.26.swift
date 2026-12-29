public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMediaHubAddingPeoplePolicy: Hashable, Sendable, JSON.Coded {
        indirect case anyone(Dropbox.TeamLogMediaHubAddingPeoplePolicyAnyone)
        indirect case teamOnly(Dropbox.TeamLogMediaHubAddingPeoplePolicyTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMediaHubAddingPeoplePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("anyone") { return .anyone(try Dropbox.TeamLogMediaHubAddingPeoplePolicyAnyone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamLogMediaHubAddingPeoplePolicyTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anyone(let value): try Dropbox.TeamLogMediaHubAddingPeoplePolicyAnyone.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamLogMediaHubAddingPeoplePolicyTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
