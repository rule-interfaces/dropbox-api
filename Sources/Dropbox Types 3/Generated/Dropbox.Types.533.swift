import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeExternalSharingReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeExternalSharingReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .externalSharingReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeExternalSharingReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeExternalSharingReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeExternalSharingReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalSharingReportFailed = "external_sharing_report_failed"
    }
}
