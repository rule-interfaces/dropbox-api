import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectActionStopSharing: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectActionStopSharing.Tag

        public init() {
            self.tag = .protectActionStopSharing
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectActionStopSharing.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectActionStopSharing.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectActionStopSharing {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionStopSharing = "protect_action_stop_sharing"
    }
}
