import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgExternalSharingReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgExternalSharingReportFailed.Tag

        public init() {
            self.tag = .externalSharingReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgExternalSharingReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgExternalSharingReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgExternalSharingReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalSharingReportFailed = "external_sharing_report_failed"
    }
}
