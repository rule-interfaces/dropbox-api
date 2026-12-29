import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRelinquishFolderMembershipErrorFolderOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRelinquishFolderMembershipErrorFolderOwner.Tag

        public init() {
            self.tag = .folderOwner
        }

        private init(tag: Dropbox.SharingRelinquishFolderMembershipErrorFolderOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorFolderOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorFolderOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOwner = "folder_owner"
    }
}
