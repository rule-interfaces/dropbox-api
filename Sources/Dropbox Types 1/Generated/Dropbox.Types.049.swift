import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchModeFilenameAndContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchModeFilenameAndContent.Tag

        public init() {
            self.tag = .filenameAndContent
        }

        private init(tag: Dropbox.FilesSearchModeFilenameAndContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchModeFilenameAndContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchModeFilenameAndContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filenameAndContent = "filename_and_content"
    }
}
