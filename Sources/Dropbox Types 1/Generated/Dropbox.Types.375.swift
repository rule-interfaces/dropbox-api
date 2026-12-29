import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorNoWritePermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorNoWritePermission.Tag

        public init() {
            self.tag = .noWritePermission
        }

        private init(tag: Dropbox.FilesLockFileErrorNoWritePermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLockFileErrorNoWritePermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorNoWritePermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noWritePermission = "no_write_permission"
    }
}
