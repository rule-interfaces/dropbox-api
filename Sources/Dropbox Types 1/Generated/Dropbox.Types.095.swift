import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberActionMakeEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberActionMakeEditor.Tag

        public init() {
            self.tag = .makeEditor
        }

        private init(tag: Dropbox.SharingMemberActionMakeEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberActionMakeEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberActionMakeEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case makeEditor = "make_editor"
    }
}
