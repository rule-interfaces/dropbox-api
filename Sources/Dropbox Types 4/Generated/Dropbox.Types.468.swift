import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkAccessLevelNone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkAccessLevelNone.Tag

        public init() {
            self.tag = .none
        }

        private init(tag: Dropbox.TeamLogSharedLinkAccessLevelNone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkAccessLevelNone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkAccessLevelNone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkAccessLevelReader: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkAccessLevelReader.Tag

        public init() {
            self.tag = .reader
        }

        private init(tag: Dropbox.TeamLogSharedLinkAccessLevelReader.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkAccessLevelReader.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkAccessLevelReader {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reader
    }
}
