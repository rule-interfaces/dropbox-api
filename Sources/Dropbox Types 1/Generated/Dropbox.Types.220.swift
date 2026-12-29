import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkPasswordSetPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkPasswordSetPassword.Tag
        public var setPassword: String

        public init(setPassword: String) {
            self.setPassword = setPassword
            self.tag = .setPassword
        }

        private init(tag: Dropbox.SharingLinkPasswordSetPassword.Tag, setPassword: String) {
            self.tag = tag
            self.setPassword = setPassword
        }
    }
}

extension Dropbox.SharingLinkPasswordSetPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkPasswordSetPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setPassword = "set_password"
    }
}
