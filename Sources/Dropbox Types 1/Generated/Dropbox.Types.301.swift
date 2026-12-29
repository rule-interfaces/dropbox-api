import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDesktopPlatformLinux: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamDesktopPlatformLinux.Tag

        public init() {
            self.tag = .linux
        }

        private init(tag: Dropbox.TeamDesktopPlatformLinux.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamDesktopPlatformLinux.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamDesktopPlatformLinux {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case linux
    }
}
