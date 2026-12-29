import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDownloadPolicyTypeAllow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDownloadPolicyTypeAllow.Tag

        public init() {
            self.tag = .allow
        }

        private init(tag: Dropbox.TeamLogDownloadPolicyTypeAllow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDownloadPolicyTypeAllow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDownloadPolicyTypeAllow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allow
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDownloadPolicyTypeDisallow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDownloadPolicyTypeDisallow.Tag

        public init() {
            self.tag = .disallow
        }

        private init(tag: Dropbox.TeamLogDownloadPolicyTypeDisallow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDownloadPolicyTypeDisallow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDownloadPolicyTypeDisallow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disallow
    }
}
