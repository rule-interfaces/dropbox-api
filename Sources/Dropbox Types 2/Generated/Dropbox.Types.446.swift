import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFoldersCreateReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFoldersCreateReportDetails.Tag

        public init() {
            self.tag = .teamFoldersCreateReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamFoldersCreateReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFoldersCreateReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFoldersCreateReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFoldersCreateReportDetails = "team_folders_create_report_details"
    }
}
