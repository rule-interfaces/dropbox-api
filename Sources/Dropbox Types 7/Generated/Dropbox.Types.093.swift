public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSharedFolderJoinPolicy: Hashable, Sendable, JSON.Coded {
        indirect case fromTeamOnly(Dropbox.TeamPoliciesSharedFolderJoinPolicyFromTeamOnly)
        indirect case fromAnyone(Dropbox.TeamPoliciesSharedFolderJoinPolicyFromAnyone)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSharedFolderJoinPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("from_team_only") { return .fromTeamOnly(try Dropbox.TeamPoliciesSharedFolderJoinPolicyFromTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("from_anyone") { return .fromAnyone(try Dropbox.TeamPoliciesSharedFolderJoinPolicyFromAnyone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fromTeamOnly(let value): try Dropbox.TeamPoliciesSharedFolderJoinPolicyFromTeamOnly.coder.json(value)
                case .fromAnyone(let value): try Dropbox.TeamPoliciesSharedFolderJoinPolicyFromAnyone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
