import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorIsFamily: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorIsFamily.Tag

        public init() {
            self.tag = .isFamily
        }

        private init(tag: Dropbox.SharingSharePathErrorIsFamily.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorIsFamily.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorIsFamily {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isFamily = "is_family"
    }
}
