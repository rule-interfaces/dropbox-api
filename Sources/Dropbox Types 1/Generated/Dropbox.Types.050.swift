public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchModeDeletedFilename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchModeDeletedFilename.Tag

        public init() {
            self.tag = .deletedFilename
        }

        private init(tag: Dropbox.FilesSearchModeDeletedFilename.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchModeDeletedFilename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchModeDeletedFilename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deletedFilename = "deleted_filename"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperCursor: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: String, expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.expiration = expiration
        }
    }
}
