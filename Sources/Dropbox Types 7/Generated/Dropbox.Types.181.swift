import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails.Tag
        public var failureReason: Dropbox.TeamReportsTeamReportFailureReason

        public init(failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.failureReason = failureReason
            self.tag = .noPasswordLinkGenReportFailedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails.Tag, failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.tag = tag
            self.failureReason = failureReason
        }
    }
}

extension Dropbox.TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkGenReportFailedDetails = "no_password_link_gen_report_failed_details"
    }
}
