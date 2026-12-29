import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddV2ResultUserCreationFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultUserCreationFailed.Tag
        public var userCreationFailed: String?

        public init(userCreationFailed: String? = nil) {
            self.userCreationFailed = userCreationFailed
            self.tag = .userCreationFailed
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultUserCreationFailed.Tag, userCreationFailed: String?) {
            self.tag = tag
            self.userCreationFailed = userCreationFailed
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultUserCreationFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultUserCreationFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userCreationFailed = "user_creation_failed"
    }
}
