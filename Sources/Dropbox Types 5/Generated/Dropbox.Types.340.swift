import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesFileProviderMigrationPolicyStateEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
