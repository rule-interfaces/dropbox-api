import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderArchiveJobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderArchiveJobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.TeamTeamFolderArchiveJobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderArchiveJobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderArchiveJobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}
