import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamProfileChangeBackground: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamProfileChangeBackground.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamProfileChangeBackground
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamProfileChangeBackground.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamProfileChangeBackground.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamProfileChangeBackground {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeBackground = "team_profile_change_background"
    }
}
