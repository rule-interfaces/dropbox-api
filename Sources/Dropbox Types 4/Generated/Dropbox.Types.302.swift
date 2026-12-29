import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamProfileChangeLogo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamProfileChangeLogo.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamProfileChangeLogo
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamProfileChangeLogo.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamProfileChangeLogo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamProfileChangeLogo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeLogo = "team_profile_change_logo"
    }
}
