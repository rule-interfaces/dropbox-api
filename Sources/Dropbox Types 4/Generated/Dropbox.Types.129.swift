import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfTeamJoin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfTeamJoin.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfTeamJoin
        }

        private init(tag: Dropbox.TeamLogEventTypeSfTeamJoin.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfTeamJoin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfTeamJoin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamJoin = "sf_team_join"
    }
}
