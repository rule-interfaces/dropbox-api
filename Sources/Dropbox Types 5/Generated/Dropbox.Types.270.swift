import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedLinkCreatePolicyDefaultNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultNoOne.Tag

        public init() {
            self.tag = .defaultNoOne
        }

        private init(tag: Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultNoOne = "default_no_one"
    }
}
