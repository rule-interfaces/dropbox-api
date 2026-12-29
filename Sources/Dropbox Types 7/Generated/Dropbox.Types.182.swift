import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails.Tag
        public var failureReason: Dropbox.TeamReportsTeamReportFailureReason

        public init(failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.failureReason = failureReason
            self.tag = .noPasswordLinkViewReportFailedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails.Tag, failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.tag = tag
            self.failureReason = failureReason
        }
    }
}

extension Dropbox.TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkViewReportFailedDetails = "no_password_link_view_report_failed_details"
    }
}
