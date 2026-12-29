import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplayAddingPeoplePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplayAddingPeoplePolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replayAddingPeoplePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeReplayAddingPeoplePolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplayAddingPeoplePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplayAddingPeoplePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayAddingPeoplePolicyChanged = "replay_adding_people_policy_changed"
    }
}
