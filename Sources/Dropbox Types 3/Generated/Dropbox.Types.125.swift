import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedFoldersCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedFoldersCreateReportFailed.Tag

        public init() {
            self.tag = .sharedFoldersCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedFoldersCreateReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedFoldersCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedFoldersCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFoldersCreateReportFailed = "shared_folders_create_report_failed"
    }
}
