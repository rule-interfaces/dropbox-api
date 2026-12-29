import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRequestedVisibilityPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRequestedVisibilityPublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.SharingRequestedVisibilityPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRequestedVisibilityPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRequestedVisibilityPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}
