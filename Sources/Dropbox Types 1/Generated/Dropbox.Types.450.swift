import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUnshareFolderErrorFolderContainsSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingUnshareFolderErrorFolderContainsSharedFolder.Tag

        public init() {
            self.tag = .folderContainsSharedFolder
        }

        private init(tag: Dropbox.SharingUnshareFolderErrorFolderContainsSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingUnshareFolderErrorFolderContainsSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingUnshareFolderErrorFolderContainsSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderContainsSharedFolder = "folder_contains_shared_folder"
    }
}
