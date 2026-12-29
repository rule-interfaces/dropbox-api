import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesEnforceLinkPasswordPolicyRequired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesEnforceLinkPasswordPolicyRequired.Tag

        public init() {
            self.tag = .required
        }

        private init(tag: Dropbox.TeamPoliciesEnforceLinkPasswordPolicyRequired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesEnforceLinkPasswordPolicyRequired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesEnforceLinkPasswordPolicyRequired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case required
    }
}
