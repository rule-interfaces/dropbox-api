import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesFileLockingPolicyStateEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesFileLockingPolicyStateEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamPoliciesFileLockingPolicyStateEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesFileLockingPolicyStateEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesFileLockingPolicyStateEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
