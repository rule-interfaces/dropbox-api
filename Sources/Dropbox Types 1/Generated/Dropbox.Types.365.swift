import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorTooManySharedFolderTargets: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorTooManySharedFolderTargets.Tag

        public init() {
            self.tag = .tooManySharedFolderTargets
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorTooManySharedFolderTargets.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorTooManySharedFolderTargets.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorTooManySharedFolderTargets {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManySharedFolderTargets = "too_many_shared_folder_targets"
    }
}
