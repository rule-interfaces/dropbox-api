import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamProfileAddLogo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamProfileAddLogo.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamProfileAddLogo
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamProfileAddLogo.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamProfileAddLogo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamProfileAddLogo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileAddLogo = "team_profile_add_logo"
    }
}
