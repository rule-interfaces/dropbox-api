import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListFileMembersIndividualResultResult: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingListFileMembersIndividualResultResult.Tag
        public var memberCount: UInt32
        public var members: Dropbox.SharingSharedFileMembers

        public init(memberCount: UInt32, members: Dropbox.SharingSharedFileMembers) {
            self.memberCount = memberCount
            self.members = members
            self.tag = .result
        }

        private init(tag: Dropbox.SharingListFileMembersIndividualResultResult.Tag, memberCount: UInt32, members: Dropbox.SharingSharedFileMembers) {
            self.tag = tag
            self.memberCount = memberCount
            self.members = members
        }
    }
}

extension Dropbox.SharingListFileMembersIndividualResultResult.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingListFileMembersIndividualResultResult {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case result
    }
}
