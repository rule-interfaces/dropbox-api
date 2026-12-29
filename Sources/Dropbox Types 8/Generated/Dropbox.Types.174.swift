import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderArchiveErrorTeamSharedDropboxError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderArchiveErrorTeamSharedDropboxError.Tag
        public var teamSharedDropboxError: Dropbox.TeamTeamFolderTeamSharedDropboxError

        public init(teamSharedDropboxError: Dropbox.TeamTeamFolderTeamSharedDropboxError) {
            self.teamSharedDropboxError = teamSharedDropboxError
            self.tag = .teamSharedDropboxError
        }

        private init(tag: Dropbox.TeamTeamFolderArchiveErrorTeamSharedDropboxError.Tag, teamSharedDropboxError: Dropbox.TeamTeamFolderTeamSharedDropboxError) {
            self.tag = tag
            self.teamSharedDropboxError = teamSharedDropboxError
        }
    }
}

extension Dropbox.TeamTeamFolderArchiveErrorTeamSharedDropboxError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderArchiveErrorTeamSharedDropboxError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSharedDropboxError = "team_shared_dropbox_error"
    }
}
