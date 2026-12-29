import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeRansomwareAlertCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeRansomwareAlertCreateReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ransomwareAlertCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeRansomwareAlertCreateReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeRansomwareAlertCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeRansomwareAlertCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ransomwareAlertCreateReportFailed = "ransomware_alert_create_report_failed"
    }
}
