import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingShareFolderErrorEmailUnverified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingShareFolderErrorEmailUnverified.Tag

        public init() {
            self.tag = .emailUnverified
        }

        private init(tag: Dropbox.SharingShareFolderErrorEmailUnverified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingShareFolderErrorEmailUnverified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingShareFolderErrorEmailUnverified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailUnverified = "email_unverified"
    }
}
