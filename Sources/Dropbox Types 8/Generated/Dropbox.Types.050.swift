public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderListResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var hasMore: Bool
        public var teamFolders: [Dropbox.TeamTeamFolderMetadata]

        public init(cursor: String, hasMore: Bool, teamFolders: [Dropbox.TeamTeamFolderMetadata]) {
            self.cursor = cursor
            self.hasMore = hasMore
            self.teamFolders = teamFolders
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTokenGetAuthenticatedAdminResult: Hashable, Sendable, JSON.Coded {
        public var adminProfile: Dropbox.TeamTeamMemberProfile

        public init(adminProfile: Dropbox.TeamTeamMemberProfile) {
            self.adminProfile = adminProfile
        }
    }
}
