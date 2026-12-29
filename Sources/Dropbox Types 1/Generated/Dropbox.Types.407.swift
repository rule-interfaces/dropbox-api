import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamAddSecondaryEmailResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultSuccess.Tag
        public var email: String
        public var isVerified: Bool

        public init(email: String, isVerified: Bool) {
            self.email = email
            self.isVerified = isVerified
            self.tag = .success
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultSuccess.Tag, email: String, isVerified: Bool) {
            self.tag = tag
            self.email = email
            self.isVerified = isVerified
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
