import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharingFileAccessErrorInvalidFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharingFileAccessErrorInvalidFile.Tag

        public init() {
            self.tag = .invalidFile
        }

        private init(tag: Dropbox.SharingSharingFileAccessErrorInvalidFile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharingFileAccessErrorInvalidFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharingFileAccessErrorInvalidFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidFile = "invalid_file"
    }
}
