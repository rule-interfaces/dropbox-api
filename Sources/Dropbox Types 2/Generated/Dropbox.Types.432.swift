import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmmCreateExceptionsReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmmCreateExceptionsReportDetails.Tag

        public init() {
            self.tag = .emmCreateExceptionsReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmmCreateExceptionsReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmmCreateExceptionsReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmmCreateExceptionsReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmCreateExceptionsReportDetails = "emm_create_exceptions_report_details"
    }
}
