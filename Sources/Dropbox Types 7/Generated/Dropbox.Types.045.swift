public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonGroupSummary: Hashable, Sendable, JSON.Coded {
        public var groupId: String
        public var groupManagementType: Dropbox.TeamCommonGroupManagementType
        public var groupName: String
        public var groupExternalId: String?
        public var memberCount: UInt32?

        public init(groupId: String, groupManagementType: Dropbox.TeamCommonGroupManagementType, groupName: String, groupExternalId: String? = nil, memberCount: UInt32? = nil) {
            self.groupId = groupId
            self.groupManagementType = groupManagementType
            self.groupName = groupName
            self.groupExternalId = groupExternalId
            self.memberCount = memberCount
        }
    }
}
