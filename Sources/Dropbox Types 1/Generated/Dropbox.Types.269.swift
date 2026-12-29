import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveFolderMemberErrorFolderOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveFolderMemberErrorFolderOwner.Tag

        public init() {
            self.tag = .folderOwner
        }

        private init(tag: Dropbox.SharingRemoveFolderMemberErrorFolderOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRemoveFolderMemberErrorFolderOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveFolderMemberErrorFolderOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOwner = "folder_owner"
    }
}
