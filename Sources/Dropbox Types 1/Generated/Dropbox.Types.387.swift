import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingResolvedVisibilitySharedFolderOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingResolvedVisibilitySharedFolderOnly.Tag

        public init() {
            self.tag = .sharedFolderOnly
        }

        private init(tag: Dropbox.SharingResolvedVisibilitySharedFolderOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingResolvedVisibilitySharedFolderOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingResolvedVisibilitySharedFolderOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderOnly = "shared_folder_only"
    }
}
