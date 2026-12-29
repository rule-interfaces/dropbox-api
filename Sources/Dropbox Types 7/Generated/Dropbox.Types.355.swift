public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesRolloutMethod: Hashable, Sendable, JSON.Coded {
        indirect case unlinkAll(Dropbox.TeamPoliciesRolloutMethodUnlinkAll)
        indirect case unlinkMostInactive(Dropbox.TeamPoliciesRolloutMethodUnlinkMostInactive)
        indirect case addMemberToExceptions(Dropbox.TeamPoliciesRolloutMethodAddMemberToExceptions)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesRolloutMethod {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("unlink_all") { return .unlinkAll(try Dropbox.TeamPoliciesRolloutMethodUnlinkAll.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unlink_most_inactive") { return .unlinkMostInactive(try Dropbox.TeamPoliciesRolloutMethodUnlinkMostInactive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("add_member_to_exceptions") {
                    return .addMemberToExceptions(try Dropbox.TeamPoliciesRolloutMethodAddMemberToExceptions.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unlinkAll(let value): try Dropbox.TeamPoliciesRolloutMethodUnlinkAll.coder.json(value)
                case .unlinkMostInactive(let value): try Dropbox.TeamPoliciesRolloutMethodUnlinkMostInactive.coder.json(value)
                case .addMemberToExceptions(let value): try Dropbox.TeamPoliciesRolloutMethodAddMemberToExceptions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
