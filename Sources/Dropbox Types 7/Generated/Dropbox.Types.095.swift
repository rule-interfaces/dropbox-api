public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSharedFolderMemberPolicy: Hashable, Sendable, JSON.Coded {
        indirect case team(Dropbox.TeamPoliciesSharedFolderMemberPolicyTeam)
        indirect case anyone(Dropbox.TeamPoliciesSharedFolderMemberPolicyAnyone)
        indirect case teamAndApproved(Dropbox.TeamPoliciesSharedFolderMemberPolicyTeamAndApproved)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSharedFolderMemberPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.TeamPoliciesSharedFolderMemberPolicyTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("anyone") { return .anyone(try Dropbox.TeamPoliciesSharedFolderMemberPolicyAnyone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_approved") { return .teamAndApproved(try Dropbox.TeamPoliciesSharedFolderMemberPolicyTeamAndApproved.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .team(let value): try Dropbox.TeamPoliciesSharedFolderMemberPolicyTeam.coder.json(value)
                case .anyone(let value): try Dropbox.TeamPoliciesSharedFolderMemberPolicyAnyone.coder.json(value)
                case .teamAndApproved(let value): try Dropbox.TeamPoliciesSharedFolderMemberPolicyTeamAndApproved.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
