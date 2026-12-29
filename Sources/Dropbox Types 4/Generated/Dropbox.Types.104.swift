import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFoldersCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFoldersCreateReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFoldersCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFoldersCreateReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFoldersCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFoldersCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFoldersCreateReportFailed = "team_folders_create_report_failed"
    }
}
