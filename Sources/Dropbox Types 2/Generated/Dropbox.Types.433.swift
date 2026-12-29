import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmmCreateUsageReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmmCreateUsageReportDetails.Tag

        public init() {
            self.tag = .emmCreateUsageReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmmCreateUsageReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmmCreateUsageReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmmCreateUsageReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmCreateUsageReportDetails = "emm_create_usage_report_details"
    }
}
