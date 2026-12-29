import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorUploadTrafficLimitReached: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorUploadTrafficLimitReached.Tag

        public init() {
            self.tag = .uploadTrafficLimitReached
        }

        private init(tag: Dropbox.FilesWriteErrorUploadTrafficLimitReached.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorUploadTrafficLimitReached.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorUploadTrafficLimitReached {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uploadTrafficLimitReached = "upload_traffic_limit_reached"
    }
}
