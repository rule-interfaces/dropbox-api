import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesFileProviderMigrationPolicyStateDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
