public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails.Tag
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.endDate = endDate
            self.startDate = startDate
            self.tag = .noExpirationLinkGenCreateReportDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails.Tag,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.tag = tag
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}

extension Dropbox.TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noExpirationLinkGenCreateReportDetails = "no_expiration_link_gen_create_report_details"
    }
}
