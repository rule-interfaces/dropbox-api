import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoPasswordLinkGenReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkGenReportFailed.Tag

        public init() {
            self.tag = .noPasswordLinkGenReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkGenReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkGenReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkGenReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkGenReportFailed = "no_password_link_gen_report_failed"
    }
}
