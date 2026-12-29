import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderArchiveJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderArchiveJobStatusFailed.Tag
        public var failed: Dropbox.TeamTeamFolderArchiveError

        public init(failed: Dropbox.TeamTeamFolderArchiveError) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.TeamTeamFolderArchiveJobStatusFailed.Tag, failed: Dropbox.TeamTeamFolderArchiveError) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.TeamTeamFolderArchiveJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderArchiveJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}
