import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamProfileChangeLogo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeLogo.Tag

        public init() {
            self.tag = .teamProfileChangeLogo
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeLogo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeLogo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeLogo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeLogo = "team_profile_change_logo"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamProfileChangeName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeName.Tag

        public init() {
            self.tag = .teamProfileChangeName
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeName.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeName = "team_profile_change_name"
    }
}
