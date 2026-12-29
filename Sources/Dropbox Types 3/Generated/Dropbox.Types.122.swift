import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgRansomwareAlertCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReport.Tag

        public init() {
            self.tag = .ransomwareAlertCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ransomwareAlertCreateReport = "ransomware_alert_create_report"
    }
}
