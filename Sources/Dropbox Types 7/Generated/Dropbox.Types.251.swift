import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamPoliciesFileProviderMigrationPolicyState
        public var previousValue: Dropbox.TeamPoliciesFileProviderMigrationPolicyState

        public init(newValue: Dropbox.TeamPoliciesFileProviderMigrationPolicyState, previousValue: Dropbox.TeamPoliciesFileProviderMigrationPolicyState) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .fileProviderMigrationPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamPoliciesFileProviderMigrationPolicyState,
            previousValue: Dropbox.TeamPoliciesFileProviderMigrationPolicyState
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileProviderMigrationPolicyChangedDetails = "file_provider_migration_policy_changed_details"
    }
}
