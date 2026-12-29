import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveFolderMemberErrorMemberError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveFolderMemberErrorMemberError.Tag
        public var memberError: Dropbox.SharingSharedFolderMemberError

        public init(memberError: Dropbox.SharingSharedFolderMemberError) {
            self.memberError = memberError
            self.tag = .memberError
        }

        private init(tag: Dropbox.SharingRemoveFolderMemberErrorMemberError.Tag, memberError: Dropbox.SharingSharedFolderMemberError) {
            self.tag = tag
            self.memberError = memberError
        }
    }
}

extension Dropbox.SharingRemoveFolderMemberErrorMemberError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveFolderMemberErrorMemberError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberError = "member_error"
    }
}
