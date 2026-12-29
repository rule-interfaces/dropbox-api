import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileResultEntrySuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileResultEntrySuccess.Tag
        public var lock: Dropbox.FilesFileLock
        public var metadata: Dropbox.FilesMetadata

        public init(lock: Dropbox.FilesFileLock, metadata: Dropbox.FilesMetadata) {
            self.lock = lock
            self.metadata = metadata
            self.tag = .success
        }

        private init(tag: Dropbox.FilesLockFileResultEntrySuccess.Tag, lock: Dropbox.FilesFileLock, metadata: Dropbox.FilesMetadata) {
            self.tag = tag
            self.lock = lock
            self.metadata = metadata
        }
    }
}

extension Dropbox.FilesLockFileResultEntrySuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileResultEntrySuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
