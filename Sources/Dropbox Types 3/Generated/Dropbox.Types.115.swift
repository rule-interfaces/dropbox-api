import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoPasswordLinkGenCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkGenCreateReport.Tag

        public init() {
            self.tag = .noPasswordLinkGenCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoPasswordLinkGenCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkGenCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoPasswordLinkGenCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPasswordLinkGenCreateReport = "no_password_link_gen_create_report"
    }
}
