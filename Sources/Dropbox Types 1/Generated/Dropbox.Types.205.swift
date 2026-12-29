import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilitySharedFolderOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilitySharedFolderOnly.Tag

        public init() {
            self.tag = .sharedFolderOnly
        }

        private init(tag: Dropbox.SharingVisibilitySharedFolderOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilitySharedFolderOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilitySharedFolderOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderOnly = "shared_folder_only"
    }
}
