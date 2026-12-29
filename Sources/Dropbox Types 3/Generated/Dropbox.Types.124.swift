import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedFoldersCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedFoldersCreateReport.Tag

        public init() {
            self.tag = .sharedFoldersCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedFoldersCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedFoldersCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedFoldersCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFoldersCreateReport = "shared_folders_create_report"
    }
}
