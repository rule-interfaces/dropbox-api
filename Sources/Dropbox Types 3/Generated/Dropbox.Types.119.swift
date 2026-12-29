import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgOutdatedLinkViewCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgOutdatedLinkViewCreateReport.Tag

        public init() {
            self.tag = .outdatedLinkViewCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgOutdatedLinkViewCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgOutdatedLinkViewCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgOutdatedLinkViewCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outdatedLinkViewCreateReport = "outdated_link_view_create_report"
    }
}
