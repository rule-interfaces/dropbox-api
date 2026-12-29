import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileLockingPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileLockingPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileLockingPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeFileLockingPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileLockingPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileLockingPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLockingPolicyChanged = "file_locking_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileProviderMigrationPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileProviderMigrationPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileProviderMigrationPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeFileProviderMigrationPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileProviderMigrationPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileProviderMigrationPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileProviderMigrationPolicyChanged = "file_provider_migration_policy_changed"
    }
}
