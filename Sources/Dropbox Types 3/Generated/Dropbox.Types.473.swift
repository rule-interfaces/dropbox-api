import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileLockingLockStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileLockingLockStatusChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileLockingLockStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeFileLockingLockStatusChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileLockingLockStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileLockingLockStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLockingLockStatusChanged = "file_locking_lock_status_changed"
    }
}
