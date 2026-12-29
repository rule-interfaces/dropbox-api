public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListMembersAppsResult: Hashable, Sendable, JSON.Coded {
        public var apps: [Dropbox.TeamMemberLinkedApps]
        public var hasMore: Bool
        public var cursor: String?

        public init(apps: [Dropbox.TeamMemberLinkedApps], hasMore: Bool, cursor: String? = nil) {
            self.apps = apps
            self.hasMore = hasMore
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListTeamAppsResult: Hashable, Sendable, JSON.Coded {
        public var apps: [Dropbox.TeamMemberLinkedApps]
        public var hasMore: Bool
        public var cursor: String?

        public init(apps: [Dropbox.TeamMemberLinkedApps], hasMore: Bool, cursor: String? = nil) {
            self.apps = apps
            self.hasMore = hasMore
            self.cursor = cursor
        }
    }
}
