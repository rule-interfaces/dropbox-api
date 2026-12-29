import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryEncryption: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryEncryption.Tag

        public init() {
            self.tag = .encryption
        }

        private init(tag: Dropbox.TeamLogEventCategoryEncryption.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryEncryption.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryEncryption {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryption
    }
}
