import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserResultUserIsOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperAddPaperDocUserResultUserIsOwner.Tag

        public init() {
            self.tag = .userIsOwner
        }

        private init(tag: Dropbox.PaperAddPaperDocUserResultUserIsOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperAddPaperDocUserResultUserIsOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperAddPaperDocUserResultUserIsOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userIsOwner = "user_is_owner"
    }
}
