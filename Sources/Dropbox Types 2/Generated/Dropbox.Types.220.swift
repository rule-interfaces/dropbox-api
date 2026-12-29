import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgComputerBackupPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgComputerBackupPolicyChanged.Tag

        public init() {
            self.tag = .computerBackupPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgComputerBackupPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgComputerBackupPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgComputerBackupPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerBackupPolicyChanged = "computer_backup_policy_changed"
    }
}
