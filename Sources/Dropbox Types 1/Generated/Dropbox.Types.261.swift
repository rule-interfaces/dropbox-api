import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSaveUrlErrorDownloadFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSaveUrlErrorDownloadFailed.Tag

        public init() {
            self.tag = .downloadFailed
        }

        private init(tag: Dropbox.FilesSaveUrlErrorDownloadFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSaveUrlErrorDownloadFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSaveUrlErrorDownloadFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case downloadFailed = "download_failed"
    }
}
