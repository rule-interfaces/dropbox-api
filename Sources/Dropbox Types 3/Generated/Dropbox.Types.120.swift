import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgOutdatedLinkViewReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgOutdatedLinkViewReportFailed.Tag

        public init() {
            self.tag = .outdatedLinkViewReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgOutdatedLinkViewReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgOutdatedLinkViewReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgOutdatedLinkViewReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outdatedLinkViewReportFailed = "outdated_link_view_report_failed"
    }
}
