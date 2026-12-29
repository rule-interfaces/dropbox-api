import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailErrorPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailErrorPath.Tag
        public var path: Dropbox.FilesLookupError

        public init(path: Dropbox.FilesLookupError) {
            self.path = path
            self.tag = .path
        }

        private init(tag: Dropbox.FilesThumbnailErrorPath.Tag, path: Dropbox.FilesLookupError) {
            self.tag = tag
            self.path = path
        }
    }
}

extension Dropbox.FilesThumbnailErrorPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailErrorPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}
