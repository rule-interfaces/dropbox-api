import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileProviderMigrationPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileProviderMigrationPolicyChanged.Tag

        public init() {
            self.tag = .fileProviderMigrationPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileProviderMigrationPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileProviderMigrationPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileProviderMigrationPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileProviderMigrationPolicyChanged = "file_provider_migration_policy_changed"
    }
}
