import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategorySpreadsheet: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategorySpreadsheet.Tag

        public init() {
            self.tag = .spreadsheet
        }

        private init(tag: Dropbox.FilesFileCategorySpreadsheet.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategorySpreadsheet.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategorySpreadsheet {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spreadsheet
    }
}
