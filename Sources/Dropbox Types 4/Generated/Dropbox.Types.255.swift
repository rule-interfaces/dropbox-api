import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplaySharingPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplaySharingPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replaySharingPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeReplaySharingPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplaySharingPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplaySharingPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replaySharingPolicyChanged = "replay_sharing_policy_changed"
    }
}
