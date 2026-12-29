import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionCreateViewLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionCreateViewLink.Tag

        public init() {
            self.tag = .createViewLink
        }

        private init(tag: Dropbox.SharingFolderActionCreateViewLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionCreateViewLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionCreateViewLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createViewLink = "create_view_link"
    }
}
