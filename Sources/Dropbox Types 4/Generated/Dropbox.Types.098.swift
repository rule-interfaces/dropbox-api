import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFoldersCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFoldersCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFoldersCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFoldersCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFoldersCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFoldersCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFoldersCreateReport = "shared_folders_create_report"
    }
}
