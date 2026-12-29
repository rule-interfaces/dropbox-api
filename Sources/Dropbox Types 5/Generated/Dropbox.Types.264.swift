import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedFolderMemberPolicyTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedFolderMemberPolicyTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.TeamPoliciesSharedFolderMemberPolicyTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedFolderMemberPolicyTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedFolderMemberPolicyTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
