import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSecondaryEmailVerified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSecondaryEmailVerified.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .secondaryEmailVerified
        }

        private init(tag: Dropbox.TeamLogEventTypeSecondaryEmailVerified.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSecondaryEmailVerified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSecondaryEmailVerified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryEmailVerified = "secondary_email_verified"
    }
}
