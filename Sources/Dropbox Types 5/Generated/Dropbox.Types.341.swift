import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesFileProviderMigrationPolicyStateDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
