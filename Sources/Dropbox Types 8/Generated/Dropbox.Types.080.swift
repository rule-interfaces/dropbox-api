import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileMemberRemoveActionResultMemberError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileMemberRemoveActionResultMemberError.Tag
        public var memberError: Dropbox.SharingFileMemberActionError

        public init(memberError: Dropbox.SharingFileMemberActionError) {
            self.memberError = memberError
            self.tag = .memberError
        }

        private init(tag: Dropbox.SharingFileMemberRemoveActionResultMemberError.Tag, memberError: Dropbox.SharingFileMemberActionError) {
            self.tag = tag
            self.memberError = memberError
        }
    }
}

extension Dropbox.SharingFileMemberRemoveActionResultMemberError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileMemberRemoveActionResultMemberError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberError = "member_error"
    }
}
