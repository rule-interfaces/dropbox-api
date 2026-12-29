import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesEnforceLinkPasswordPolicyOptional: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesEnforceLinkPasswordPolicyOptional.Tag

        public init() {
            self.tag = .optional
        }

        private init(tag: Dropbox.TeamPoliciesEnforceLinkPasswordPolicyOptional.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesEnforceLinkPasswordPolicyOptional.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesEnforceLinkPasswordPolicyOptional {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optional
    }
}
