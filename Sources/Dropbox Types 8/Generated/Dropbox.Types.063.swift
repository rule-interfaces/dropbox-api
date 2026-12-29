import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSaveUrlJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSaveUrlJobStatusFailed.Tag
        public var failed: Dropbox.FilesSaveUrlError

        public init(failed: Dropbox.FilesSaveUrlError) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.FilesSaveUrlJobStatusFailed.Tag, failed: Dropbox.FilesSaveUrlError) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.FilesSaveUrlJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSaveUrlJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatch: Hashable, Sendable, JSON.Coded {
        public var matchType: Dropbox.FilesSearchMatchType
        public var metadata: Dropbox.FilesMetadata

        public init(matchType: Dropbox.FilesSearchMatchType, metadata: Dropbox.FilesMetadata) {
            self.matchType = matchType
            self.metadata = metadata
        }
    }
}
