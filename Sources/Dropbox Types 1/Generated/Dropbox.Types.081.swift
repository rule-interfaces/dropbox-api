import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionEditContents: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionEditContents.Tag

        public init() {
            self.tag = .editContents
        }

        private init(tag: Dropbox.SharingFolderActionEditContents.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionEditContents.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionEditContents {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editContents = "edit_contents"
    }
}
