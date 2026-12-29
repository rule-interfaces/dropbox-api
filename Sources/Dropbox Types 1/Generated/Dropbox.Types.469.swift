import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorIsVault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorIsVault.Tag

        public init() {
            self.tag = .isVault
        }

        private init(tag: Dropbox.SharingSharePathErrorIsVault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorIsVault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorIsVault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isVault = "is_vault"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorIsVaultLocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorIsVaultLocked.Tag

        public init() {
            self.tag = .isVaultLocked
        }

        private init(tag: Dropbox.SharingSharePathErrorIsVaultLocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorIsVaultLocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorIsVaultLocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isVaultLocked = "is_vault_locked"
    }
}
