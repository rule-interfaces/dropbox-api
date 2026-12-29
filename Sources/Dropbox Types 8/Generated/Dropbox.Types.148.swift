import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeatureValuePaperAsFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeatureValuePaperAsFiles.Tag
        public var paperAsFiles: Dropbox.UsersPaperAsFilesValue

        public init(paperAsFiles: Dropbox.UsersPaperAsFilesValue) {
            self.paperAsFiles = paperAsFiles
            self.tag = .paperAsFiles
        }

        private init(tag: Dropbox.UsersUserFeatureValuePaperAsFiles.Tag, paperAsFiles: Dropbox.UsersPaperAsFilesValue) {
            self.tag = tag
            self.paperAsFiles = paperAsFiles
        }
    }
}

extension Dropbox.UsersUserFeatureValuePaperAsFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeatureValuePaperAsFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperAsFiles = "paper_as_files"
    }
}
