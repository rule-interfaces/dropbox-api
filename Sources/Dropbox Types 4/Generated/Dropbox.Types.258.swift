import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendAndTrackPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendAndTrackPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendAndTrackPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeSendAndTrackPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendAndTrackPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendAndTrackPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackPolicyChanged = "send_and_track_policy_changed"
    }
}
