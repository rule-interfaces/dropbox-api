import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesFileProviderMigrationPolicyStateImmediate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateImmediate.Tag

        public init() {
            self.tag = .immediate
        }

        private init(tag: Dropbox.TeamPoliciesFileProviderMigrationPolicyStateImmediate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateImmediate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyStateImmediate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case immediate
    }
}
