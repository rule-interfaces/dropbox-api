public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSharedFolderMembersInheritancePolicy: Hashable, Sendable, JSON.Coded {
        indirect case dontInheritMembers(Dropbox.TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers)
        indirect case inheritMembers(Dropbox.TeamLogSharedFolderMembersInheritancePolicyInheritMembers)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSharedFolderMembersInheritancePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("dont_inherit_members") {
                    return .dontInheritMembers(try Dropbox.TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("inherit_members") {
                    return .inheritMembers(try Dropbox.TeamLogSharedFolderMembersInheritancePolicyInheritMembers.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dontInheritMembers(let value): try Dropbox.TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers.coder.json(value)
                case .inheritMembers(let value): try Dropbox.TeamLogSharedFolderMembersInheritancePolicyInheritMembers.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
