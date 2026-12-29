import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMoveIntoFamilyErrorIsSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMoveIntoFamilyErrorIsSharedFolder.Tag

        public init() {
            self.tag = .isSharedFolder
        }

        private init(tag: Dropbox.FilesMoveIntoFamilyErrorIsSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesMoveIntoFamilyErrorIsSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMoveIntoFamilyErrorIsSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isSharedFolder = "is_shared_folder"
    }
}
