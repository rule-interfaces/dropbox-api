import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoPasswordLinkViewReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkViewReportFailed.Tag

        public init() {
            self.tag = .noPasswordLinkViewReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkViewReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkViewReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkViewReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkViewReportFailed = "no_password_link_view_report_failed"
    }
}
