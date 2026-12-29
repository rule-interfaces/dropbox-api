import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamFoldersCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamFoldersCreateReportFailed.Tag

        public init() {
            self.tag = .teamFoldersCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamFoldersCreateReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamFoldersCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamFoldersCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFoldersCreateReportFailed = "team_folders_create_report_failed"
    }
}
