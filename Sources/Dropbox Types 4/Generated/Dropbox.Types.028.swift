import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSecondaryEmailDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSecondaryEmailDeleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .secondaryEmailDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeSecondaryEmailDeleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSecondaryEmailDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSecondaryEmailDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryEmailDeleted = "secondary_email_deleted"
    }
}
