import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkPasswordRemovePassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkPasswordRemovePassword.Tag

        public init() {
            self.tag = .removePassword
        }

        private init(tag: Dropbox.SharingLinkPasswordRemovePassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkPasswordRemovePassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkPasswordRemovePassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removePassword = "remove_password"
    }
}
