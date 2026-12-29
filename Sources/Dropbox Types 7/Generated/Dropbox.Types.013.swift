public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperFoldersContainingPaperDoc: Hashable, Sendable, JSON.Coded {
        public var folderSharingPolicyType: Dropbox.PaperFolderSharingPolicyType?
        public var folders: [Dropbox.PaperFolder]?

        public init(folderSharingPolicyType: Dropbox.PaperFolderSharingPolicyType? = nil, folders: [Dropbox.PaperFolder]? = nil) {
            self.folderSharingPolicyType = folderSharingPolicyType
            self.folders = folders
        }
    }
}
