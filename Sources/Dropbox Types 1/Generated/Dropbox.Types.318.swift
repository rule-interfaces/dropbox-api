import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashViewedExternalAiActivityReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashViewedExternalAiActivityReportDetails.Tag

        public init() {
            self.tag = .dashViewedExternalAiActivityReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashViewedExternalAiActivityReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashViewedExternalAiActivityReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashViewedExternalAiActivityReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashViewedExternalAiActivityReportDetails = "dash_viewed_external_ai_activity_report_details"
    }
}
