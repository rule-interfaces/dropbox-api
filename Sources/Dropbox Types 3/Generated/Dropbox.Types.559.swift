import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeClassificationChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeClassificationChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .classificationChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeClassificationChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeClassificationChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeClassificationChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classificationChangePolicy = "classification_change_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeComputerBackupPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeComputerBackupPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .computerBackupPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeComputerBackupPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeComputerBackupPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeComputerBackupPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerBackupPolicyChanged = "computer_backup_policy_changed"
    }
}
