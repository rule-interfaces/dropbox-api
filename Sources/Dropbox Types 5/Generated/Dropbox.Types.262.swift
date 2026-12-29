import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers.Tag

        public init() {
            self.tag = .members
        }

        private init(tag: Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicyMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case members
    }
}
