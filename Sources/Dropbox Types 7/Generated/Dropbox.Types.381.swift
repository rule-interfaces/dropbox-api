public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSharingFolderJoinPolicy: Hashable, Sendable, JSON.Coded {
        indirect case fromAnyone(Dropbox.TeamLogSharingFolderJoinPolicyFromAnyone)
        indirect case fromTeamOnly(Dropbox.TeamLogSharingFolderJoinPolicyFromTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSharingFolderJoinPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("from_anyone") { return .fromAnyone(try Dropbox.TeamLogSharingFolderJoinPolicyFromAnyone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("from_team_only") { return .fromTeamOnly(try Dropbox.TeamLogSharingFolderJoinPolicyFromTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fromAnyone(let value): try Dropbox.TeamLogSharingFolderJoinPolicyFromAnyone.coder.json(value)
                case .fromTeamOnly(let value): try Dropbox.TeamLogSharingFolderJoinPolicyFromTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
