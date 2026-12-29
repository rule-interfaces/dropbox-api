import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDeviceTypeMobile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDeviceTypeMobile.Tag

        public init() {
            self.tag = .mobile
        }

        private init(tag: Dropbox.TeamLogDeviceTypeMobile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDeviceTypeMobile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDeviceTypeMobile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobile
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDesktopSessionLogInfo: Hashable, Sendable, JSON.Coded {
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
        }
    }
}
