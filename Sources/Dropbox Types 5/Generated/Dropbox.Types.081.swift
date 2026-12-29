import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamUserSelectorArgEmail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserSelectorArgEmail.Tag
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
            self.tag = .email
        }

        private init(tag: Dropbox.TeamUserSelectorArgEmail.Tag, email: String?) {
            self.tag = tag
            self.email = email
        }
    }
}

extension Dropbox.TeamUserSelectorArgEmail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserSelectorArgEmail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
