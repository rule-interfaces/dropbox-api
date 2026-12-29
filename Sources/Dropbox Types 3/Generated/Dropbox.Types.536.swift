import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoExpirationLinkGenCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoExpirationLinkGenCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noExpirationLinkGenCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeNoExpirationLinkGenCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoExpirationLinkGenCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoExpirationLinkGenCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noExpirationLinkGenCreateReport = "no_expiration_link_gen_create_report"
    }
}
