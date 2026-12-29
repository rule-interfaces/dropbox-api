import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder.Tag

        public init() {
            self.tag = .unsupportedFolder
        }

        private init(tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedFolder = "unsupported_folder"
    }
}
