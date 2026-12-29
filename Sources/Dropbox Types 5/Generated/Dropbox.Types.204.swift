import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesOfficeAddInPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesOfficeAddInPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamPoliciesOfficeAddInPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesOfficeAddInPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesOfficeAddInPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
