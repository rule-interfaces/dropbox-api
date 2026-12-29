import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkActionRemovePassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkActionRemovePassword.Tag

        public init() {
            self.tag = .removePassword
        }

        private init(tag: Dropbox.SharingLinkActionRemovePassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkActionRemovePassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkActionRemovePassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removePassword = "remove_password"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkActionSetExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkActionSetExpiry.Tag

        public init() {
            self.tag = .setExpiry
        }

        private init(tag: Dropbox.SharingLinkActionSetExpiry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkActionSetExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkActionSetExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setExpiry = "set_expiry"
    }
}
