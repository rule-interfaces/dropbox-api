import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonFolderIsInsideSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonFolderIsInsideSharedFolder.Tag

        public init() {
            self.tag = .folderIsInsideSharedFolder
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonFolderIsInsideSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonFolderIsInsideSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonFolderIsInsideSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderIsInsideSharedFolder = "folder_is_inside_shared_folder"
    }
}
