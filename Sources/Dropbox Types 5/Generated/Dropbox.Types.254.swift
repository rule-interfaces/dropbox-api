import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUploadApiRateLimitValueLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUploadApiRateLimitValueLimit.Tag
        public var limit: UInt32?

        public init(limit: UInt32? = nil) {
            self.limit = limit
            self.tag = .limit
        }

        private init(tag: Dropbox.TeamUploadApiRateLimitValueLimit.Tag, limit: UInt32?) {
            self.tag = tag
            self.limit = limit
        }
    }
}

extension Dropbox.TeamUploadApiRateLimitValueLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUploadApiRateLimitValueLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limit
    }
}
