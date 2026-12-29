import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEmmCreateUsageReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEmmCreateUsageReport.Tag

        public init() {
            self.tag = .emmCreateUsageReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEmmCreateUsageReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEmmCreateUsageReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEmmCreateUsageReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmCreateUsageReport = "emm_create_usage_report"
    }
}
