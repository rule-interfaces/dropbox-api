import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoPasswordLinkViewCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoPasswordLinkViewCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noPasswordLinkViewCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeNoPasswordLinkViewCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkViewCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoPasswordLinkViewCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkViewCreateReport = "no_password_link_view_create_report"
    }
}
