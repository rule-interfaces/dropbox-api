import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct FilesUploadSessionFinishBatchLaunchAsyncJobId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishBatchLaunchAsyncJobId.Tag
        public var asyncJobId: String?

        public init(asyncJobId: String? = nil) {
            self.asyncJobId = asyncJobId
            self.tag = .asyncJobId
        }

        private init(tag: Dropbox.FilesUploadSessionFinishBatchLaunchAsyncJobId.Tag, asyncJobId: String?) {
            self.tag = tag
            self.asyncJobId = asyncJobId
        }
    }
}

extension Dropbox.FilesUploadSessionFinishBatchLaunchAsyncJobId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishBatchLaunchAsyncJobId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asyncJobId = "async_job_id"
    }
}
