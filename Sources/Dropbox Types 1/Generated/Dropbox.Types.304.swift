import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActorLogInfoReseller: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActorLogInfoReseller.Tag
        public var resellerEmail: String
        public var resellerName: String

        public init(resellerEmail: String, resellerName: String) {
            self.resellerEmail = resellerEmail
            self.resellerName = resellerName
            self.tag = .reseller
        }

        private init(tag: Dropbox.TeamLogActorLogInfoReseller.Tag, resellerEmail: String, resellerName: String) {
            self.tag = tag
            self.resellerEmail = resellerEmail
            self.resellerName = resellerName
        }
    }
}

extension Dropbox.TeamLogActorLogInfoReseller.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActorLogInfoReseller {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reseller
    }
}
