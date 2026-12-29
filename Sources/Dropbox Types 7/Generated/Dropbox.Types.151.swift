import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileLockingLockStatusChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileLockingLockStatusChangedDetails.Tag
        public var newValue: Dropbox.TeamLogLockStatus
        public var previousValue: Dropbox.TeamLogLockStatus

        public init(newValue: Dropbox.TeamLogLockStatus, previousValue: Dropbox.TeamLogLockStatus) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .fileLockingLockStatusChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileLockingLockStatusChangedDetails.Tag, newValue: Dropbox.TeamLogLockStatus, previousValue: Dropbox.TeamLogLockStatus) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileLockingLockStatusChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileLockingLockStatusChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLockingLockStatusChangedDetails = "file_locking_lock_status_changed_details"
    }
}
