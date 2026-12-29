import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorFileNotShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorFileNotShared.Tag

        public init() {
            self.tag = .fileNotShared
        }

        private init(tag: Dropbox.FilesLockFileErrorFileNotShared.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLockFileErrorFileNotShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorFileNotShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileNotShared = "file_not_shared"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorInternalError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorInternalError.Tag

        public init() {
            self.tag = .internalError
        }

        private init(tag: Dropbox.FilesLockFileErrorInternalError.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLockFileErrorInternalError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorInternalError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalError = "internal_error"
    }
}
