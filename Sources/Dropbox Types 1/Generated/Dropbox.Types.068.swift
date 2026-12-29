import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionEditContents: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionEditContents.Tag

        public init() {
            self.tag = .editContents
        }

        private init(tag: Dropbox.SharingFileActionEditContents.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionEditContents.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionEditContents {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editContents = "edit_contents"
    }
}
