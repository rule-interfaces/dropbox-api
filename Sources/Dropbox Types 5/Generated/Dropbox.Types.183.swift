import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddResultDuplicateMemberPersistentId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultDuplicateMemberPersistentId.Tag
        public var duplicateMemberPersistentId: String?

        public init(duplicateMemberPersistentId: String? = nil) {
            self.duplicateMemberPersistentId = duplicateMemberPersistentId
            self.tag = .duplicateMemberPersistentId
        }

        private init(tag: Dropbox.TeamMemberAddResultDuplicateMemberPersistentId.Tag, duplicateMemberPersistentId: String?) {
            self.tag = tag
            self.duplicateMemberPersistentId = duplicateMemberPersistentId
        }
    }
}

extension Dropbox.TeamMemberAddResultDuplicateMemberPersistentId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultDuplicateMemberPersistentId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicateMemberPersistentId = "duplicate_member_persistent_id"
    }
}
