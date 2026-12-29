import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamProfileRemoveBackground: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamProfileRemoveBackground.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamProfileRemoveBackground
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamProfileRemoveBackground.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamProfileRemoveBackground.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamProfileRemoveBackground {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileRemoveBackground = "team_profile_remove_background"
    }
}
