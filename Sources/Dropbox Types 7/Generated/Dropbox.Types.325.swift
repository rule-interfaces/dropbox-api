import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorLookupFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorLookupFailed.Tag
        public var lookupFailed: Dropbox.FilesUploadSessionLookupError

        public init(lookupFailed: Dropbox.FilesUploadSessionLookupError) {
            self.lookupFailed = lookupFailed
            self.tag = .lookupFailed
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorLookupFailed.Tag, lookupFailed: Dropbox.FilesUploadSessionLookupError) {
            self.tag = tag
            self.lookupFailed = lookupFailed
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorLookupFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorLookupFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lookupFailed = "lookup_failed"
    }
}
