import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeaturePaperAsFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeaturePaperAsFiles.Tag

        public init() {
            self.tag = .paperAsFiles
        }

        private init(tag: Dropbox.UsersUserFeaturePaperAsFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.UsersUserFeaturePaperAsFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeaturePaperAsFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperAsFiles = "paper_as_files"
    }
}
