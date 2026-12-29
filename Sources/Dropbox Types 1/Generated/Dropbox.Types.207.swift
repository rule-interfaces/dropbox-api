import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRequestedLinkAccessLevelEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRequestedLinkAccessLevelEditor.Tag

        public init() {
            self.tag = .editor
        }

        private init(tag: Dropbox.SharingRequestedLinkAccessLevelEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRequestedLinkAccessLevelEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRequestedLinkAccessLevelEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editor
    }
}
