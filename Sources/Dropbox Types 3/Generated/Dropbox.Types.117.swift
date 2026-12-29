import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoPasswordLinkViewCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkViewCreateReport.Tag

        public init() {
            self.tag = .noPasswordLinkViewCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkViewCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkViewCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkViewCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkViewCreateReport = "no_password_link_view_create_report"
    }
}
