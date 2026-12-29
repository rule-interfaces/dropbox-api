import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFoldersCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFoldersCreateReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFoldersCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFoldersCreateReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFoldersCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFoldersCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFoldersCreateReportFailed = "shared_folders_create_report_failed"
    }
}
