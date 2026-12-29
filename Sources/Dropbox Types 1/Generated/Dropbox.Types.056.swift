import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessLevelOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessLevelOwner.Tag

        public init() {
            self.tag = .owner
        }

        private init(tag: Dropbox.SharingAccessLevelOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessLevelOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessLevelOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case owner
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessLevelEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessLevelEditor.Tag

        public init() {
            self.tag = .editor
        }

        private init(tag: Dropbox.SharingAccessLevelEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessLevelEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessLevelEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editor
    }
}
