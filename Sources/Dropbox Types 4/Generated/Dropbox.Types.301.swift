import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamProfileChangeDefaultLanguage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamProfileChangeDefaultLanguage.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamProfileChangeDefaultLanguage
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamProfileChangeDefaultLanguage.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamProfileChangeDefaultLanguage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamProfileChangeDefaultLanguage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeDefaultLanguage = "team_profile_change_default_language"
    }
}
