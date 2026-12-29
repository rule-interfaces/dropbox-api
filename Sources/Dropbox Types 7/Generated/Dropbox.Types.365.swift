public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPaperMemberPolicy: Hashable, Sendable, JSON.Coded {
        indirect case anyoneWithLink(Dropbox.TeamLogPaperMemberPolicyAnyoneWithLink)
        indirect case onlyTeam(Dropbox.TeamLogPaperMemberPolicyOnlyTeam)
        indirect case teamAndExplicitlyShared(Dropbox.TeamLogPaperMemberPolicyTeamAndExplicitlyShared)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPaperMemberPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("anyone_with_link") { return .anyoneWithLink(try Dropbox.TeamLogPaperMemberPolicyAnyoneWithLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("only_team") { return .onlyTeam(try Dropbox.TeamLogPaperMemberPolicyOnlyTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_explicitly_shared") {
                    return .teamAndExplicitlyShared(try Dropbox.TeamLogPaperMemberPolicyTeamAndExplicitlyShared.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anyoneWithLink(let value): try Dropbox.TeamLogPaperMemberPolicyAnyoneWithLink.coder.json(value)
                case .onlyTeam(let value): try Dropbox.TeamLogPaperMemberPolicyOnlyTeam.coder.json(value)
                case .teamAndExplicitlyShared(let value): try Dropbox.TeamLogPaperMemberPolicyTeamAndExplicitlyShared.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
