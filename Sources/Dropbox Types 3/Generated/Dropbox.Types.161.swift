import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfTeamJoin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfTeamJoin.Tag

        public init() {
            self.tag = .sfTeamJoin
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfTeamJoin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfTeamJoin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfTeamJoin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamJoin = "sf_team_join"
    }
}
