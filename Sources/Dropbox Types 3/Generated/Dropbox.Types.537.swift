import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoExpirationLinkGenReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoExpirationLinkGenReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noExpirationLinkGenReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeNoExpirationLinkGenReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoExpirationLinkGenReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoExpirationLinkGenReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noExpirationLinkGenReportFailed = "no_expiration_link_gen_report_failed"
    }
}
