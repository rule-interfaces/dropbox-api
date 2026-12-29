import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamProfileRemoveLogo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamProfileRemoveLogo.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamProfileRemoveLogo
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamProfileRemoveLogo.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamProfileRemoveLogo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamProfileRemoveLogo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileRemoveLogo = "team_profile_remove_logo"
    }
}
