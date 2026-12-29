import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessLevelNoAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessLevelNoAccess.Tag

        public init() {
            self.tag = .noAccess
        }

        private init(tag: Dropbox.SharingAccessLevelNoAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessLevelNoAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessLevelNoAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noAccess = "no_access"
    }
}
