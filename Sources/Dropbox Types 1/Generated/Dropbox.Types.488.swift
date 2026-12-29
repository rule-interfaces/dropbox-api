import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAlphaResolvedVisibilitySharedFolderOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAlphaResolvedVisibilitySharedFolderOnly.Tag

        public init() {
            self.tag = .sharedFolderOnly
        }

        private init(tag: Dropbox.SharingAlphaResolvedVisibilitySharedFolderOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAlphaResolvedVisibilitySharedFolderOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAlphaResolvedVisibilitySharedFolderOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderOnly = "shared_folder_only"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAlphaResolvedVisibilityNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAlphaResolvedVisibilityNoOne.Tag

        public init() {
            self.tag = .noOne
        }

        private init(tag: Dropbox.SharingAlphaResolvedVisibilityNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAlphaResolvedVisibilityNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAlphaResolvedVisibilityNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noOne = "no_one"
    }
}
