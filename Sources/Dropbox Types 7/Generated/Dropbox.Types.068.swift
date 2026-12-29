import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureValueHasTeamFileEvents: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureValueHasTeamFileEvents.Tag
        public var hasTeamFileEvents: Dropbox.TeamHasTeamFileEventsValue

        public init(hasTeamFileEvents: Dropbox.TeamHasTeamFileEventsValue) {
            self.hasTeamFileEvents = hasTeamFileEvents
            self.tag = .hasTeamFileEvents
        }

        private init(tag: Dropbox.TeamFeatureValueHasTeamFileEvents.Tag, hasTeamFileEvents: Dropbox.TeamHasTeamFileEventsValue) {
            self.tag = tag
            self.hasTeamFileEvents = hasTeamFileEvents
        }
    }
}

extension Dropbox.TeamFeatureValueHasTeamFileEvents.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureValueHasTeamFileEvents {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasTeamFileEvents = "has_team_file_events"
    }
}
