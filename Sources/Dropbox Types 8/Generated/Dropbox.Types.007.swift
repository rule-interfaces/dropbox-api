public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesGetCopyReferenceResult: Hashable, Sendable, JSON.Coded {
        public var copyReference: String
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: Dropbox.FilesMetadata

        public init(copyReference: String, expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, metadata: Dropbox.FilesMetadata) {
            self.copyReference = copyReference
            self.expires = expires
            self.metadata = metadata
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSaveCopyReferenceResult: Hashable, Sendable, JSON.Coded {
        public var metadata: Dropbox.FilesMetadata

        public init(metadata: Dropbox.FilesMetadata) {
            self.metadata = metadata
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileTaggingGetTagsResult: Hashable, Sendable, JSON.Coded {
        public var pathsToTags: [Dropbox.FileTaggingPathToTags]

        public init(pathsToTags: [Dropbox.FileTaggingPathToTags]) {
            self.pathsToTags = pathsToTags
        }
    }
}
