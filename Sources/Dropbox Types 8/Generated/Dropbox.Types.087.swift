import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupsGetInfoItemGroupInfo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamGroupsGetInfoItemGroupInfo.Tag
        public var groupId: String
        public var groupManagementType: Dropbox.TeamCommonGroupManagementType
        public var groupName: String
        public var created: UInt64
        public var groupExternalId: String?
        public var memberCount: UInt32?
        public var members: [Dropbox.TeamGroupMemberInfo]?

        public init(
            groupId: String,
            groupManagementType: Dropbox.TeamCommonGroupManagementType,
            groupName: String,
            created: UInt64,
            groupExternalId: String? = nil,
            memberCount: UInt32? = nil,
            members: [Dropbox.TeamGroupMemberInfo]? = nil
        ) {
            self.groupId = groupId
            self.groupManagementType = groupManagementType
            self.groupName = groupName
            self.created = created
            self.groupExternalId = groupExternalId
            self.memberCount = memberCount
            self.members = members
            self.tag = .groupInfo
        }

        private init(
            tag: Dropbox.TeamGroupsGetInfoItemGroupInfo.Tag,
            groupId: String,
            groupManagementType: Dropbox.TeamCommonGroupManagementType,
            groupName: String,
            created: UInt64,
            groupExternalId: String?,
            memberCount: UInt32?,
            members: [Dropbox.TeamGroupMemberInfo]?
        ) {
            self.tag = tag
            self.groupId = groupId
            self.groupManagementType = groupManagementType
            self.groupName = groupName
            self.created = created
            self.groupExternalId = groupExternalId
            self.memberCount = memberCount
            self.members = members
        }
    }
}

extension Dropbox.TeamGroupsGetInfoItemGroupInfo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamGroupsGetInfoItemGroupInfo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupInfo = "group_info"
    }
}
