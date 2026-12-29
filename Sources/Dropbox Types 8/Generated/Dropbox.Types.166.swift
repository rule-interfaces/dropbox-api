import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingJobErrorRelinquishFolderMembershipError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingJobErrorRelinquishFolderMembershipError.Tag
        public var relinquishFolderMembershipError: Dropbox.SharingRelinquishFolderMembershipError

        public init(relinquishFolderMembershipError: Dropbox.SharingRelinquishFolderMembershipError) {
            self.relinquishFolderMembershipError = relinquishFolderMembershipError
            self.tag = .relinquishFolderMembershipError
        }

        private init(tag: Dropbox.SharingJobErrorRelinquishFolderMembershipError.Tag, relinquishFolderMembershipError: Dropbox.SharingRelinquishFolderMembershipError) {
            self.tag = tag
            self.relinquishFolderMembershipError = relinquishFolderMembershipError
        }
    }
}

extension Dropbox.SharingJobErrorRelinquishFolderMembershipError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingJobErrorRelinquishFolderMembershipError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relinquishFolderMembershipError = "relinquish_folder_membership_error"
    }
}
