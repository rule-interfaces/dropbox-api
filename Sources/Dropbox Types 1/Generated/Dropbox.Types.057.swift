import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessLevelViewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessLevelViewer.Tag

        public init() {
            self.tag = .viewer
        }

        private init(tag: Dropbox.SharingAccessLevelViewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessLevelViewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessLevelViewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewer
    }
}
