public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTeamMergeRequestAcceptedExtraDetails: Hashable, Sendable, JSON.Coded {
        indirect case primaryTeam(Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsPrimaryTeam)
        indirect case secondaryTeam(Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetails {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("primary_team") { return .primaryTeam(try Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsPrimaryTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("secondary_team") { return .secondaryTeam(try Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .primaryTeam(let value): try Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsPrimaryTeam.coder.json(value)
                case .secondaryTeam(let value): try Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
