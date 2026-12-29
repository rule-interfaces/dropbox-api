import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAppLinkTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAppLinkTeam.Tag

        public init() {
            self.tag = .appLinkTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAppLinkTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAppLinkTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAppLinkTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appLinkTeam = "app_link_team"
    }
}
