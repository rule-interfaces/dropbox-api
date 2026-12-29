import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoPasswordLinkGenCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoPasswordLinkGenCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noPasswordLinkGenCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeNoPasswordLinkGenCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkGenCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkGenCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkGenCreateReport = "no_password_link_gen_create_report"
    }
}
