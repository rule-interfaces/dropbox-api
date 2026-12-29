import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureHasTeamFileEvents: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureHasTeamFileEvents.Tag

        public init() {
            self.tag = .hasTeamFileEvents
        }

        private init(tag: Dropbox.TeamFeatureHasTeamFileEvents.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamFeatureHasTeamFileEvents.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureHasTeamFileEvents {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamFileEvents = "has_team_file_events"
    }
}
