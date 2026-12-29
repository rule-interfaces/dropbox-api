import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers.Tag

        public init() {
            self.tag = .dontInheritMembers
        }

        private init(tag: Dropbox.TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedFolderMembersInheritancePolicyDontInheritMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dontInheritMembers = "dont_inherit_members"
    }
}
