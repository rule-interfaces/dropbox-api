import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocPermissionLevelEdit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperPaperDocPermissionLevelEdit.Tag

        public init() {
            self.tag = .edit
        }

        private init(tag: Dropbox.PaperPaperDocPermissionLevelEdit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperPaperDocPermissionLevelEdit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperPaperDocPermissionLevelEdit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edit
    }
}
