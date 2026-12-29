public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesGroupCreation: Hashable, Sendable, JSON.Coded {
        indirect case adminsAndMembers(Dropbox.TeamPoliciesGroupCreationAdminsAndMembers)
        indirect case adminsOnly(Dropbox.TeamPoliciesGroupCreationAdminsOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesGroupCreation {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admins_and_members") { return .adminsAndMembers(try Dropbox.TeamPoliciesGroupCreationAdminsAndMembers.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("admins_only") { return .adminsOnly(try Dropbox.TeamPoliciesGroupCreationAdminsOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminsAndMembers(let value): try Dropbox.TeamPoliciesGroupCreationAdminsAndMembers.coder.json(value)
                case .adminsOnly(let value): try Dropbox.TeamPoliciesGroupCreationAdminsOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
