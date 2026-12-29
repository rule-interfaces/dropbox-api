import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionShareLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionShareLink.Tag

        public init() {
            self.tag = .shareLink
        }

        private init(tag: Dropbox.SharingFolderActionShareLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionShareLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionShareLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shareLink = "share_link"
    }
}
