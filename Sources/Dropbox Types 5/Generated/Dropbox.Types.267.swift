import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedLinkCreatePolicyDefaultPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultPublic.Tag

        public init() {
            self.tag = .defaultPublic
        }

        private init(tag: Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultPublic = "default_public"
    }
}
