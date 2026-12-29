import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeenStatePlatformTypeMobileAndroid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SeenStatePlatformTypeMobileAndroid.Tag

        public init() {
            self.tag = .mobileAndroid
        }

        private init(tag: Dropbox.SeenStatePlatformTypeMobileAndroid.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SeenStatePlatformTypeMobileAndroid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SeenStatePlatformTypeMobileAndroid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobileAndroid = "mobile_android"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeenStatePlatformTypeApi: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SeenStatePlatformTypeApi.Tag

        public init() {
            self.tag = .api
        }

        private init(tag: Dropbox.SeenStatePlatformTypeApi.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SeenStatePlatformTypeApi.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SeenStatePlatformTypeApi {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}
