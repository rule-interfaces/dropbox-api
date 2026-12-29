import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamProfileAddLogo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamProfileAddLogo.Tag

        public init() {
            self.tag = .teamProfileAddLogo
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamProfileAddLogo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileAddLogo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileAddLogo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileAddLogo = "team_profile_add_logo"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamProfileChangeBackground: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeBackground.Tag

        public init() {
            self.tag = .teamProfileChangeBackground
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeBackground.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeBackground.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeBackground {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeBackground = "team_profile_change_background"
    }
}
