import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedFolderMembersInheritancePolicyInheritMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedFolderMembersInheritancePolicyInheritMembers.Tag

        public init() {
            self.tag = .inheritMembers
        }

        private init(tag: Dropbox.TeamLogSharedFolderMembersInheritancePolicyInheritMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedFolderMembersInheritancePolicyInheritMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedFolderMembersInheritancePolicyInheritMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inheritMembers = "inherit_members"
    }
}
