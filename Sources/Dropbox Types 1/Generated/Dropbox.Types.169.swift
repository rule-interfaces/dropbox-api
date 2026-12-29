import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct SharingInviteeInfoEmail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingInviteeInfoEmail.Tag
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
            self.tag = .email
        }

        private init(tag: Dropbox.SharingInviteeInfoEmail.Tag, email: String?) {
            self.tag = tag
            self.email = email
        }
    }
}

extension Dropbox.SharingInviteeInfoEmail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingInviteeInfoEmail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
