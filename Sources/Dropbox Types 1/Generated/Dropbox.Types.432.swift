import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorNoWritePermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorNoWritePermission.Tag

        public init() {
            self.tag = .noWritePermission
        }

        private init(tag: Dropbox.FilesWriteErrorNoWritePermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorNoWritePermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorNoWritePermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noWritePermission = "no_write_permission"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorInsufficientSpace: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorInsufficientSpace.Tag

        public init() {
            self.tag = .insufficientSpace
        }

        private init(tag: Dropbox.FilesWriteErrorInsufficientSpace.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorInsufficientSpace.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorInsufficientSpace {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insufficientSpace = "insufficient_space"
    }
}
