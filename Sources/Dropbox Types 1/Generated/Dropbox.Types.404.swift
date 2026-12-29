import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHasTeamFileEventsValueEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamHasTeamFileEventsValueEnabled.Tag
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamHasTeamFileEventsValueEnabled.Tag, enabled: Bool?) {
            self.tag = tag
            self.enabled = enabled
        }
    }
}

extension Dropbox.TeamHasTeamFileEventsValueEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamHasTeamFileEventsValueEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
