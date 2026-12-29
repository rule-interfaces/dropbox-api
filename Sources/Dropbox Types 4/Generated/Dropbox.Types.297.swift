import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMergeTo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMergeTo.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMergeTo
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMergeTo.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMergeTo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMergeTo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeTo = "team_merge_to"
    }
}
