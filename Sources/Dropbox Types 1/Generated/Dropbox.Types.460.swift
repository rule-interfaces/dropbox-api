import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderAccessErrorUnmounted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedFolderAccessErrorUnmounted.Tag

        public init() {
            self.tag = .unmounted
        }

        private init(tag: Dropbox.SharingSharedFolderAccessErrorUnmounted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedFolderAccessErrorUnmounted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedFolderAccessErrorUnmounted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unmounted
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderMemberErrorInvalidDropboxId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedFolderMemberErrorInvalidDropboxId.Tag

        public init() {
            self.tag = .invalidDropboxId
        }

        private init(tag: Dropbox.SharingSharedFolderMemberErrorInvalidDropboxId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedFolderMemberErrorInvalidDropboxId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedFolderMemberErrorInvalidDropboxId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidDropboxId = "invalid_dropbox_id"
    }
}
