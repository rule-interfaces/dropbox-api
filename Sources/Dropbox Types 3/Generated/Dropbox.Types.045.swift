import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSecondaryEmailVerified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSecondaryEmailVerified.Tag

        public init() {
            self.tag = .secondaryEmailVerified
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSecondaryEmailVerified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSecondaryEmailVerified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSecondaryEmailVerified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryEmailVerified = "secondary_email_verified"
    }
}
