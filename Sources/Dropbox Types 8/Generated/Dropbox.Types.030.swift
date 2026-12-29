public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeLinkedAppBatchResult: Hashable, Sendable, JSON.Coded {
        public var revokeLinkedAppStatus: [Dropbox.TeamRevokeLinkedAppStatus]

        public init(revokeLinkedAppStatus: [Dropbox.TeamRevokeLinkedAppStatus]) {
            self.revokeLinkedAppStatus = revokeLinkedAppStatus
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamExcludedUsersListResult: Hashable, Sendable, JSON.Coded {
        public var hasMore: Bool
        public var users: [Dropbox.TeamMemberProfile]
        public var cursor: String?

        public init(hasMore: Bool, users: [Dropbox.TeamMemberProfile], cursor: String? = nil) {
            self.hasMore = hasMore
            self.users = users
            self.cursor = cursor
        }
    }
}
