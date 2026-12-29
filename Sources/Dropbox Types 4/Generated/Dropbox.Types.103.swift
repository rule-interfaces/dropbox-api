import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFoldersCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFoldersCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFoldersCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFoldersCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFoldersCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFoldersCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFoldersCreateReport = "team_folders_create_report"
    }
}
