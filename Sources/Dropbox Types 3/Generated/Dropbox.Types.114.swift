import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoExpirationLinkGenReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoExpirationLinkGenReportFailed.Tag

        public init() {
            self.tag = .noExpirationLinkGenReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoExpirationLinkGenReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoExpirationLinkGenReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoExpirationLinkGenReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noExpirationLinkGenReportFailed = "no_expiration_link_gen_report_failed"
    }
}
