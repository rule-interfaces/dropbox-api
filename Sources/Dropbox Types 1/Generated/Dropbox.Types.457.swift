import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderAccessErrorInvalidId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedFolderAccessErrorInvalidId.Tag

        public init() {
            self.tag = .invalidId
        }

        private init(tag: Dropbox.SharingSharedFolderAccessErrorInvalidId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedFolderAccessErrorInvalidId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedFolderAccessErrorInvalidId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidId = "invalid_id"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderAccessErrorNotAMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedFolderAccessErrorNotAMember.Tag

        public init() {
            self.tag = .notAMember
        }

        private init(tag: Dropbox.SharingSharedFolderAccessErrorNotAMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedFolderAccessErrorNotAMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedFolderAccessErrorNotAMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notAMember = "not_a_member"
    }
}
