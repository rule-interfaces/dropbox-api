import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectActionStopSharing: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectActionStopSharing.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectActionStopSharing
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectActionStopSharing.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectActionStopSharing.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectActionStopSharing {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionStopSharing = "protect_action_stop_sharing"
    }
}
