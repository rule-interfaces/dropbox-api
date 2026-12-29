import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoExpirationLinkGenCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoExpirationLinkGenCreateReport.Tag

        public init() {
            self.tag = .noExpirationLinkGenCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoExpirationLinkGenCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoExpirationLinkGenCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoExpirationLinkGenCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noExpirationLinkGenCreateReport = "no_expiration_link_gen_create_report"
    }
}
