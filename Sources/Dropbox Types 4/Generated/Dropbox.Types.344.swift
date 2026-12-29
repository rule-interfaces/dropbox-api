import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPolicyTypeDisposition: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPolicyTypeDisposition.Tag

        public init() {
            self.tag = .disposition
        }

        private init(tag: Dropbox.TeamLogPolicyTypeDisposition.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPolicyTypeDisposition.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPolicyTypeDisposition {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disposition
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPolicyTypeRetention: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPolicyTypeRetention.Tag

        public init() {
            self.tag = .retention
        }

        private init(tag: Dropbox.TeamLogPolicyTypeRetention.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPolicyTypeRetention.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPolicyTypeRetention {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retention
    }
}
