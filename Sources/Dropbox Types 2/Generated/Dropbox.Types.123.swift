import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileLockingLockStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileLockingLockStatusChanged.Tag

        public init() {
            self.tag = .fileLockingLockStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileLockingLockStatusChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileLockingLockStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileLockingLockStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLockingLockStatusChanged = "file_locking_lock_status_changed"
    }
}
