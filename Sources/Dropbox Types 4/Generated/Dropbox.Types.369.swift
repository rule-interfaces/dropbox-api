import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodLenovoOauth: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodLenovoOauth.Tag

        public init() {
            self.tag = .lenovoOauth
        }

        private init(tag: Dropbox.TeamLogLoginMethodLenovoOauth.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodLenovoOauth.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodLenovoOauth {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lenovoOauth = "lenovo_oauth"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodPasskey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodPasskey.Tag

        public init() {
            self.tag = .passkey
        }

        private init(tag: Dropbox.TeamLogLoginMethodPasskey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodPasskey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodPasskey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkey
    }
}
