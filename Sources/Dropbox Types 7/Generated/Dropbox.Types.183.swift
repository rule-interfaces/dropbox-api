import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsOutdatedLinkViewReportFailedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsOutdatedLinkViewReportFailedDetails.Tag
        public var failureReason: Dropbox.TeamReportsTeamReportFailureReason

        public init(failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.failureReason = failureReason
            self.tag = .outdatedLinkViewReportFailedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsOutdatedLinkViewReportFailedDetails.Tag, failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.tag = tag
            self.failureReason = failureReason
        }
    }
}

extension Dropbox.TeamLogEventDetailsOutdatedLinkViewReportFailedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsOutdatedLinkViewReportFailedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outdatedLinkViewReportFailedDetails = "outdated_link_view_report_failed_details"
    }
}
