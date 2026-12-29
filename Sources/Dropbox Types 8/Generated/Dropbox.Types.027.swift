public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupsMembersListResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var hasMore: Bool
        public var members: [Dropbox.TeamGroupMemberInfo]

        public init(cursor: String, hasMore: Bool, members: [Dropbox.TeamGroupMemberInfo]) {
            self.cursor = cursor
            self.hasMore = hasMore
            self.members = members
        }
    }
}

extension Dropbox {
    public enum TeamGroupsGetInfoItem: Hashable, Sendable, JSON.Coded {
        indirect case idNotFound(Dropbox.TeamGroupsGetInfoItemIdNotFound)
        indirect case groupInfo(Dropbox.TeamGroupsGetInfoItemGroupInfo)
        case other(JSON)
    }
}

extension Dropbox.TeamGroupsGetInfoItem {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("group_info") { return .groupInfo(try Dropbox.TeamGroupsGetInfoItemGroupInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("id_not_found") { return .idNotFound(try Dropbox.TeamGroupsGetInfoItemIdNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .idNotFound(let value): try Dropbox.TeamGroupsGetInfoItemIdNotFound.coder.json(value)
                case .groupInfo(let value): try Dropbox.TeamGroupsGetInfoItemGroupInfo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
