import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamProfileChangeDefaultLanguage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeDefaultLanguage.Tag

        public init() {
            self.tag = .teamProfileChangeDefaultLanguage
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamProfileChangeDefaultLanguage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeDefaultLanguage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileChangeDefaultLanguage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeDefaultLanguage = "team_profile_change_default_language"
    }
}
