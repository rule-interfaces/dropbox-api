import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonFolderContainsSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonFolderContainsSharedFolder.Tag

        public init() {
            self.tag = .folderContainsSharedFolder
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonFolderContainsSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonFolderContainsSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonFolderContainsSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderContainsSharedFolder = "folder_contains_shared_folder"
    }
}
