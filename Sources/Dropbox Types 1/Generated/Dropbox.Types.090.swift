import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionCreateLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionCreateLink.Tag

        public init() {
            self.tag = .createLink
        }

        private init(tag: Dropbox.SharingFolderActionCreateLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionCreateLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionCreateLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createLink = "create_link"
    }
}
