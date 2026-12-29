import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessInheritanceInherit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessInheritanceInherit.Tag

        public init() {
            self.tag = .inherit
        }

        private init(tag: Dropbox.SharingAccessInheritanceInherit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessInheritanceInherit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessInheritanceInherit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}
