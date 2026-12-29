import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderAccessErrorEmailUnverified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedFolderAccessErrorEmailUnverified.Tag

        public init() {
            self.tag = .emailUnverified
        }

        private init(tag: Dropbox.SharingSharedFolderAccessErrorEmailUnverified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedFolderAccessErrorEmailUnverified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedFolderAccessErrorEmailUnverified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailUnverified = "email_unverified"
    }
}
