import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsExportMembersReportFailDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsExportMembersReportFailDetails.Tag
        public var failureReason: Dropbox.TeamReportsTeamReportFailureReason

        public init(failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.failureReason = failureReason
            self.tag = .exportMembersReportFailDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsExportMembersReportFailDetails.Tag, failureReason: Dropbox.TeamReportsTeamReportFailureReason) {
            self.tag = tag
            self.failureReason = failureReason
        }
    }
}

extension Dropbox.TeamLogEventDetailsExportMembersReportFailDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsExportMembersReportFailDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exportMembersReportFailDetails = "export_members_report_fail_details"
    }
}
