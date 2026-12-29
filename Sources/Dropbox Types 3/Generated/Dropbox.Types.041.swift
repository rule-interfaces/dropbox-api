import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPendingSecondaryEmailAdded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPendingSecondaryEmailAdded.Tag

        public init() {
            self.tag = .pendingSecondaryEmailAdded
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPendingSecondaryEmailAdded.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPendingSecondaryEmailAdded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPendingSecondaryEmailAdded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pendingSecondaryEmailAdded = "pending_secondary_email_added"
    }
}
