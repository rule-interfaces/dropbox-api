import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderInvalidStatusErrorArchiveInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderInvalidStatusErrorArchiveInProgress.Tag

        public init() {
            self.tag = .archiveInProgress
        }

        private init(tag: Dropbox.TeamTeamFolderInvalidStatusErrorArchiveInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderInvalidStatusErrorArchiveInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderInvalidStatusErrorArchiveInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archiveInProgress = "archive_in_progress"
    }
}
