import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfTeamJoinFromOobLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfTeamJoinFromOobLink.Tag

        public init() {
            self.tag = .sfTeamJoinFromOobLink
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfTeamJoinFromOobLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfTeamJoinFromOobLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfTeamJoinFromOobLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamJoinFromOobLink = "sf_team_join_from_oob_link"
    }
}
