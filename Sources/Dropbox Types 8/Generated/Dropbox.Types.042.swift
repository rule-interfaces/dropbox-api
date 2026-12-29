public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersGetInfoV2Result: Hashable, Sendable, JSON.Coded {
        public var membersInfo: [Dropbox.TeamMembersGetInfoItemV2]

        public init(membersInfo: [Dropbox.TeamMembersGetInfoItemV2]) {
            self.membersInfo = membersInfo
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersListResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var hasMore: Bool
        public var members: [Dropbox.TeamTeamMemberInfo]

        public init(cursor: String, hasMore: Bool, members: [Dropbox.TeamTeamMemberInfo]) {
            self.cursor = cursor
            self.hasMore = hasMore
            self.members = members
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersListV2Result: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var hasMore: Bool
        public var members: [Dropbox.TeamTeamMemberInfoV2]

        public init(cursor: String, hasMore: Bool, members: [Dropbox.TeamTeamMemberInfoV2]) {
            self.cursor = cursor
            self.hasMore = hasMore
            self.members = members
        }
    }
}
