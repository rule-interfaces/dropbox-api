import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderArchiveErrorStatusError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderArchiveErrorStatusError.Tag
        public var statusError: Dropbox.TeamTeamFolderInvalidStatusError

        public init(statusError: Dropbox.TeamTeamFolderInvalidStatusError) {
            self.statusError = statusError
            self.tag = .statusError
        }

        private init(tag: Dropbox.TeamTeamFolderArchiveErrorStatusError.Tag, statusError: Dropbox.TeamTeamFolderInvalidStatusError) {
            self.tag = tag
            self.statusError = statusError
        }
    }
}

extension Dropbox.TeamTeamFolderArchiveErrorStatusError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderArchiveErrorStatusError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusError = "status_error"
    }
}
