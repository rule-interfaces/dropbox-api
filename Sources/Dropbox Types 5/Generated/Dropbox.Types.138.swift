import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderStatusArchiveInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderStatusArchiveInProgress.Tag

        public init() {
            self.tag = .archiveInProgress
        }

        private init(tag: Dropbox.TeamTeamFolderStatusArchiveInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderStatusArchiveInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderStatusArchiveInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archiveInProgress = "archive_in_progress"
    }
}
