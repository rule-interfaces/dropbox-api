import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRequestedLinkAccessLevelViewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRequestedLinkAccessLevelViewer.Tag

        public init() {
            self.tag = .viewer
        }

        private init(tag: Dropbox.SharingRequestedLinkAccessLevelViewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRequestedLinkAccessLevelViewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRequestedLinkAccessLevelViewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewer
    }
}
