public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSharedLinkCreatePolicy: Hashable, Sendable, JSON.Coded {
        indirect case defaultPublic(Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultPublic)
        indirect case defaultTeamOnly(Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly)
        indirect case teamOnly(Dropbox.TeamPoliciesSharedLinkCreatePolicyTeamOnly)
        indirect case defaultNoOne(Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultNoOne)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSharedLinkCreatePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default_public") { return .defaultPublic(try Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default_team_only") { return .defaultTeamOnly(try Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamPoliciesSharedLinkCreatePolicyTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default_no_one") { return .defaultNoOne(try Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultNoOne.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultPublic(let value): try Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultPublic.coder.json(value)
                case .defaultTeamOnly(let value): try Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamPoliciesSharedLinkCreatePolicyTeamOnly.coder.json(value)
                case .defaultNoOne(let value): try Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultNoOne.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
