import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionCreateEditLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionCreateEditLink.Tag

        public init() {
            self.tag = .createEditLink
        }

        private init(tag: Dropbox.SharingFolderActionCreateEditLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionCreateEditLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionCreateEditLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createEditLink = "create_edit_link"
    }
}
