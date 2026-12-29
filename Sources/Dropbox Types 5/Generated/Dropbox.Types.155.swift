import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMobileClientPlatformIpad: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMobileClientPlatformIpad.Tag

        public init() {
            self.tag = .ipad
        }

        private init(tag: Dropbox.TeamMobileClientPlatformIpad.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamMobileClientPlatformIpad.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMobileClientPlatformIpad {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipad
    }
}
