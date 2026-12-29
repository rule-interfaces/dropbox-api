public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails.Tag
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.endDate = endDate
            self.startDate = startDate
            self.tag = .noPasswordLinkViewCreateReportDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails.Tag,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.tag = tag
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}

extension Dropbox.TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkViewCreateReportDetails = "no_password_link_view_create_report_details"
    }
}
