import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedFolderMemberPolicyAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedFolderMemberPolicyAnyone.Tag

        public init() {
            self.tag = .anyone
        }

        private init(tag: Dropbox.TeamPoliciesSharedFolderMemberPolicyAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedFolderMemberPolicyAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedFolderMemberPolicyAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anyone
    }
}
