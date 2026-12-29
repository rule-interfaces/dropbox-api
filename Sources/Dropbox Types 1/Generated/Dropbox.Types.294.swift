import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeenStatePlatformTypeWeb: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SeenStatePlatformTypeWeb.Tag

        public init() {
            self.tag = .web
        }

        private init(tag: Dropbox.SeenStatePlatformTypeWeb.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SeenStatePlatformTypeWeb.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SeenStatePlatformTypeWeb {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case web
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeenStatePlatformTypeDesktop: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SeenStatePlatformTypeDesktop.Tag

        public init() {
            self.tag = .desktop
        }

        private init(tag: Dropbox.SeenStatePlatformTypeDesktop.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SeenStatePlatformTypeDesktop.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SeenStatePlatformTypeDesktop {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case desktop
    }
}
