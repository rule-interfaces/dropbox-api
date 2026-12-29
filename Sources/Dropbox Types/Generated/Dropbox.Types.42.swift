import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingJobErrorRemoveFolderMemberError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingJobErrorRemoveFolderMemberError.Tag
        public var removeFolderMemberError: Dropbox.SharingRemoveFolderMemberError

        public init(removeFolderMemberError: Dropbox.SharingRemoveFolderMemberError) {
            self.removeFolderMemberError = removeFolderMemberError
            self.tag = .removeFolderMemberError
        }

        private init(tag: Dropbox.SharingJobErrorRemoveFolderMemberError.Tag, removeFolderMemberError: Dropbox.SharingRemoveFolderMemberError) {
            self.tag = tag
            self.removeFolderMemberError = removeFolderMemberError
        }
    }
}

extension Dropbox.SharingJobErrorRemoveFolderMemberError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingJobErrorRemoveFolderMemberError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removeFolderMemberError = "remove_folder_member_error"
    }
}
