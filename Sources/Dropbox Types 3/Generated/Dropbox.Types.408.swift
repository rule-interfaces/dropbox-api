import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashViewedExternalAiActivityReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashViewedExternalAiActivityReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashViewedExternalAiActivityReport
        }

        private init(tag: Dropbox.TeamLogEventTypeDashViewedExternalAiActivityReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashViewedExternalAiActivityReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashViewedExternalAiActivityReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashViewedExternalAiActivityReport = "dash_viewed_external_ai_activity_report"
    }
}
