import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamExcludedUsersUpdateStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamExcludedUsersUpdateStatusSuccess.Tag

        public init() {
            self.tag = .success
        }

        private init(tag: Dropbox.TeamExcludedUsersUpdateStatusSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamExcludedUsersUpdateStatusSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamExcludedUsersUpdateStatusSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryEmailsSecondaryEmail: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var isVerified: Bool

        public init(email: String, isVerified: Bool) {
            self.email = email
            self.isVerified = isVerified
        }
    }
}
