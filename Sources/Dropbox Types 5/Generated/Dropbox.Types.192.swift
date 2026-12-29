import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddV2ResultDuplicateExternalMemberId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultDuplicateExternalMemberId.Tag
        public var duplicateExternalMemberId: String?

        public init(duplicateExternalMemberId: String? = nil) {
            self.duplicateExternalMemberId = duplicateExternalMemberId
            self.tag = .duplicateExternalMemberId
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultDuplicateExternalMemberId.Tag, duplicateExternalMemberId: String?) {
            self.tag = tag
            self.duplicateExternalMemberId = duplicateExternalMemberId
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultDuplicateExternalMemberId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultDuplicateExternalMemberId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicateExternalMemberId = "duplicate_external_member_id"
    }
}
