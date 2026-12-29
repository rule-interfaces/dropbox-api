import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkActionSetPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkActionSetPassword.Tag

        public init() {
            self.tag = .setPassword
        }

        private init(tag: Dropbox.SharingLinkActionSetPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkActionSetPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkActionSetPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setPassword = "set_password"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharingFileAccessErrorNoPermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharingFileAccessErrorNoPermission.Tag

        public init() {
            self.tag = .noPermission
        }

        private init(tag: Dropbox.SharingSharingFileAccessErrorNoPermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharingFileAccessErrorNoPermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharingFileAccessErrorNoPermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPermission = "no_permission"
    }
}
