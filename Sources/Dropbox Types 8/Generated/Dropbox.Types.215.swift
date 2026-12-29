import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorLockConflict: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorLockConflict.Tag
        public var lock: Dropbox.FilesFileLock

        public init(lock: Dropbox.FilesFileLock) {
            self.lock = lock
            self.tag = .lockConflict
        }

        private init(tag: Dropbox.FilesLockFileErrorLockConflict.Tag, lock: Dropbox.FilesFileLock) {
            self.tag = tag
            self.lock = lock
        }
    }
}

extension Dropbox.FilesLockFileErrorLockConflict.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorLockConflict {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lockConflict = "lock_conflict"
    }
}
