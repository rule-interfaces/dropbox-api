import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddResultUserAlreadyPaired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultUserAlreadyPaired.Tag
        public var userAlreadyPaired: String?

        public init(userAlreadyPaired: String? = nil) {
            self.userAlreadyPaired = userAlreadyPaired
            self.tag = .userAlreadyPaired
        }

        private init(tag: Dropbox.TeamMemberAddResultUserAlreadyPaired.Tag, userAlreadyPaired: String?) {
            self.tag = tag
            self.userAlreadyPaired = userAlreadyPaired
        }
    }
}

extension Dropbox.TeamMemberAddResultUserAlreadyPaired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultUserAlreadyPaired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAlreadyPaired = "user_already_paired"
    }
}
