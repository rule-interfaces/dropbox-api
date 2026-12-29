public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesTeamNamespacesListResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var hasMore: Bool
        public var namespaces: [Dropbox.TeamNamespacesNamespaceMetadata]

        public init(cursor: String, hasMore: Bool, namespaces: [Dropbox.TeamNamespacesNamespaceMetadata]) {
            self.cursor = cursor
            self.hasMore = hasMore
            self.namespaces = namespaces
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderGetSpaceLimitResponse: Hashable, Sendable, JSON.Coded {
        public var capsType: Dropbox.TeamTeamFolderSpaceLimitCapsType
        public var notificationTarget: Dropbox.TeamTeamFolderSpaceLimitNotificationTarget
        public var spaceLimitBytes: UInt64?

        public init(capsType: Dropbox.TeamTeamFolderSpaceLimitCapsType, notificationTarget: Dropbox.TeamTeamFolderSpaceLimitNotificationTarget, spaceLimitBytes: UInt64? = nil) {
            self.capsType = capsType
            self.notificationTarget = notificationTarget
            self.spaceLimitBytes = spaceLimitBytes
        }
    }
}
