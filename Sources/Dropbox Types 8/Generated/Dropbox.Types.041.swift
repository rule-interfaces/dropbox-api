public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMembersGetInfoItem: Hashable, Sendable, JSON.Coded {
        indirect case idNotFound(Dropbox.TeamMembersGetInfoItemIdNotFound)
        indirect case memberInfo(Dropbox.TeamMembersGetInfoItemMemberInfo)
        case other(JSON)
    }
}

extension Dropbox.TeamMembersGetInfoItem {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("member_info") { return .memberInfo(try Dropbox.TeamMembersGetInfoItemMemberInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("id_not_found") { return .idNotFound(try Dropbox.TeamMembersGetInfoItemIdNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .idNotFound(let value): try Dropbox.TeamMembersGetInfoItemIdNotFound.coder.json(value)
                case .memberInfo(let value): try Dropbox.TeamMembersGetInfoItemMemberInfo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
