public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogGetTeamEventsResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var events: [Dropbox.TeamLogTeamEvent]
        public var hasMore: Bool

        public init(cursor: String, events: [Dropbox.TeamLogTeamEvent], hasMore: Bool) {
            self.cursor = cursor
            self.events = events
            self.hasMore = hasMore
        }
    }
}
