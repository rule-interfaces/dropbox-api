import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAccessLevelViewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAccessLevelViewer.Tag

        public init() {
            self.tag = .viewer
        }

        private init(tag: Dropbox.SharingLinkAccessLevelViewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAccessLevelViewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAccessLevelViewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewer
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAccessLevelEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAccessLevelEditor.Tag

        public init() {
            self.tag = .editor
        }

        private init(tag: Dropbox.SharingLinkAccessLevelEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAccessLevelEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAccessLevelEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editor
    }
}
