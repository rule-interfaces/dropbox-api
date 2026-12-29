import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgReplayAddingPeoplePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgReplayAddingPeoplePolicyChanged.Tag

        public init() {
            self.tag = .replayAddingPeoplePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgReplayAddingPeoplePolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgReplayAddingPeoplePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgReplayAddingPeoplePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayAddingPeoplePolicyChanged = "replay_adding_people_policy_changed"
    }
}
