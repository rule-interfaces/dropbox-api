import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessInheritanceNoInherit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessInheritanceNoInherit.Tag

        public init() {
            self.tag = .noInherit
        }

        private init(tag: Dropbox.SharingAccessInheritanceNoInherit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessInheritanceNoInherit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessInheritanceNoInherit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noInherit = "no_inherit"
    }
}
