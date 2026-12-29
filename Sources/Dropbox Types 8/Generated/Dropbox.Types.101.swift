public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMembersGetInfoItemV2: Hashable, Sendable, JSON.Coded {
        indirect case idNotFound(Dropbox.TeamMembersGetInfoItemV2IdNotFound)
        indirect case memberInfo(Dropbox.TeamMembersGetInfoItemV2MemberInfo)
        case other(JSON)
    }
}

extension Dropbox.TeamMembersGetInfoItemV2 {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("member_info") { return .memberInfo(try Dropbox.TeamMembersGetInfoItemV2MemberInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("id_not_found") { return .idNotFound(try Dropbox.TeamMembersGetInfoItemV2IdNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .idNotFound(let value): try Dropbox.TeamMembersGetInfoItemV2IdNotFound.coder.json(value)
                case .memberInfo(let value): try Dropbox.TeamMembersGetInfoItemV2MemberInfo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
