import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorInsufficientQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorInsufficientQuota.Tag

        public init() {
            self.tag = .insufficientQuota
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorInsufficientQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorInsufficientQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorInsufficientQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insufficientQuota = "insufficient_quota"
    }
}
