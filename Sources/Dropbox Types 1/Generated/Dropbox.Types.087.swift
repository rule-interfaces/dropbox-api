import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionUnmount: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionUnmount.Tag

        public init() {
            self.tag = .unmount
        }

        private init(tag: Dropbox.SharingFolderActionUnmount.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionUnmount.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionUnmount {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unmount
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionUnshare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionUnshare.Tag

        public init() {
            self.tag = .unshare
        }

        private init(tag: Dropbox.SharingFolderActionUnshare.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionUnshare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionUnshare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unshare
    }
}
