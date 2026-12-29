import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSecondaryEmailDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSecondaryEmailDeleted.Tag

        public init() {
            self.tag = .secondaryEmailDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSecondaryEmailDeleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSecondaryEmailDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSecondaryEmailDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryEmailDeleted = "secondary_email_deleted"
    }
}
