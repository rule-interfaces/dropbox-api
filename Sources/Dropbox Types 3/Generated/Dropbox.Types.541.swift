import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoPasswordLinkViewReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoPasswordLinkViewReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noPasswordLinkViewReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeNoPasswordLinkViewReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkViewReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkViewReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkViewReportFailed = "no_password_link_view_report_failed"
    }
}
