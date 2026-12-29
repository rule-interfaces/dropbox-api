import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMobileClientPlatformIphone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMobileClientPlatformIphone.Tag

        public init() {
            self.tag = .iphone
        }

        private init(tag: Dropbox.TeamMobileClientPlatformIphone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamMobileClientPlatformIphone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMobileClientPlatformIphone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iphone
    }
}
