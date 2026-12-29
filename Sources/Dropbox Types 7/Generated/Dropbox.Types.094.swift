public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSharedFolderBlanketLinkRestrictionPolicy: Hashable, Sendable, JSON.Coded {
        indirect case members(Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers)
        indirect case anyone(Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyAnyone)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("members") { return .members(try Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("anyone") { return .anyone(try Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyAnyone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .members(let value): try Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers.coder.json(value)
                case .anyone(let value): try Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyAnyone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
