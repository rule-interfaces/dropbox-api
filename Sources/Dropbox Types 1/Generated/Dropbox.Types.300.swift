import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDesktopPlatformWindows: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamDesktopPlatformWindows.Tag

        public init() {
            self.tag = .windows
        }

        private init(tag: Dropbox.TeamDesktopPlatformWindows.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamDesktopPlatformWindows.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamDesktopPlatformWindows {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case windows
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDesktopPlatformMac: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamDesktopPlatformMac.Tag

        public init() {
            self.tag = .mac
        }

        private init(tag: Dropbox.TeamDesktopPlatformMac.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamDesktopPlatformMac.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamDesktopPlatformMac {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mac
    }
}
