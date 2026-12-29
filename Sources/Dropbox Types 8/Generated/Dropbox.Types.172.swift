import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderArchiveErrorAccessError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderArchiveErrorAccessError.Tag
        public var accessError: Dropbox.TeamTeamFolderAccessError

        public init(accessError: Dropbox.TeamTeamFolderAccessError) {
            self.accessError = accessError
            self.tag = .accessError
        }

        private init(tag: Dropbox.TeamTeamFolderArchiveErrorAccessError.Tag, accessError: Dropbox.TeamTeamFolderAccessError) {
            self.tag = tag
            self.accessError = accessError
        }
    }
}

extension Dropbox.TeamTeamFolderArchiveErrorAccessError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderArchiveErrorAccessError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessError = "access_error"
    }
}
