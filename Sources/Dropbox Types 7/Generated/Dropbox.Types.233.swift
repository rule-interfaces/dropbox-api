import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsComputerBackupPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsComputerBackupPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogComputerBackupPolicy
        public var previousValue: Dropbox.TeamLogComputerBackupPolicy

        public init(newValue: Dropbox.TeamLogComputerBackupPolicy, previousValue: Dropbox.TeamLogComputerBackupPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .computerBackupPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsComputerBackupPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogComputerBackupPolicy, previousValue: Dropbox.TeamLogComputerBackupPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsComputerBackupPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsComputerBackupPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerBackupPolicyChangedDetails = "computer_backup_policy_changed_details"
    }
}
