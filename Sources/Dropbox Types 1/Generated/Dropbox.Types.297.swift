import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeenStatePlatformTypeUnknown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SeenStatePlatformTypeUnknown.Tag

        public init() {
            self.tag = .unknown
        }

        private init(tag: Dropbox.SeenStatePlatformTypeUnknown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SeenStatePlatformTypeUnknown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SeenStatePlatformTypeUnknown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeenStatePlatformTypeMobile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SeenStatePlatformTypeMobile.Tag

        public init() {
            self.tag = .mobile
        }

        private init(tag: Dropbox.SeenStatePlatformTypeMobile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SeenStatePlatformTypeMobile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SeenStatePlatformTypeMobile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobile
    }
}
