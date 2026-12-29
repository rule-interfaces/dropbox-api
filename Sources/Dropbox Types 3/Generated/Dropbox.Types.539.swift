import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoPasswordLinkGenReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoPasswordLinkGenReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noPasswordLinkGenReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeNoPasswordLinkGenReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkGenReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkGenReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkGenReportFailed = "no_password_link_gen_report_failed"
    }
}
