import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamProfileAddBackground: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamProfileAddBackground.Tag

        public init() {
            self.tag = .teamProfileAddBackground
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamProfileAddBackground.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileAddBackground.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileAddBackground {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileAddBackground = "team_profile_add_background"
    }
}
