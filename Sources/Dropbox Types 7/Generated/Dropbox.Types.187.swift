import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFoldersCreateReportFailedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFoldersCreateReportFailedDetails.Tag
        public var failureReason: Dropbox.TeamReportsTeamReportFailureReason

        public init(failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.failureReason = failureReason
            self.tag = .teamFoldersCreateReportFailedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamFoldersCreateReportFailedDetails.Tag, failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.tag = tag
            self.failureReason = failureReason
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFoldersCreateReportFailedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFoldersCreateReportFailedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFoldersCreateReportFailedDetails = "team_folders_create_report_failed_details"
    }
}
