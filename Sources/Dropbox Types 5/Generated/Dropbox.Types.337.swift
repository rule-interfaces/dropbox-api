import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesFileLockingPolicyStateDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesFileLockingPolicyStateDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamPoliciesFileLockingPolicyStateDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesFileLockingPolicyStateDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesFileLockingPolicyStateDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
