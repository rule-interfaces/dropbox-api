import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeenStatePlatformTypeMobileIos: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SeenStatePlatformTypeMobileIos.Tag

        public init() {
            self.tag = .mobileIos
        }

        private init(tag: Dropbox.SeenStatePlatformTypeMobileIos.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SeenStatePlatformTypeMobileIos.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SeenStatePlatformTypeMobileIos {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobileIos = "mobile_ios"
    }
}
