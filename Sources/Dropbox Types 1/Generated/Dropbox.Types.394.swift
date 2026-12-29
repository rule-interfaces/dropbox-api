import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkActionChangeAccessLevel: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkActionChangeAccessLevel.Tag

        public init() {
            self.tag = .changeAccessLevel
        }

        private init(tag: Dropbox.SharingLinkActionChangeAccessLevel.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkActionChangeAccessLevel.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkActionChangeAccessLevel {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changeAccessLevel = "change_access_level"
    }
}
