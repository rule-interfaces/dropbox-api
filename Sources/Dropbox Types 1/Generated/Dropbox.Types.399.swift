import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharingFileAccessErrorIsFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharingFileAccessErrorIsFolder.Tag

        public init() {
            self.tag = .isFolder
        }

        private init(tag: Dropbox.SharingSharingFileAccessErrorIsFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharingFileAccessErrorIsFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharingFileAccessErrorIsFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isFolder = "is_folder"
    }
}
