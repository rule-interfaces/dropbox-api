public import Coder
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesListRevisionsResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesFileMetadata]
        public var hasMore: Bool
        public var isDeleted: Bool
        public var serverDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(entries: [Dropbox.FilesFileMetadata], hasMore: Bool, isDeleted: Bool, serverDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.entries = entries
            self.hasMore = hasMore
            self.isDeleted = isDeleted
            self.serverDeleted = serverDeleted
        }
    }
}
