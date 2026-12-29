import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct FilesWriteErrorMalformedPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorMalformedPath.Tag
        public var malformedPath: String?

        public init(malformedPath: String? = nil) {
            self.malformedPath = malformedPath
            self.tag = .malformedPath
        }

        private init(tag: Dropbox.FilesWriteErrorMalformedPath.Tag, malformedPath: String?) {
            self.tag = tag
            self.malformedPath = malformedPath
        }
    }
}

extension Dropbox.FilesWriteErrorMalformedPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorMalformedPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case malformedPath = "malformed_path"
    }
}
