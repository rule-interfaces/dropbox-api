import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUploadApiRateLimitValueUnlimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUploadApiRateLimitValueUnlimited.Tag

        public init() {
            self.tag = .unlimited
        }

        private init(tag: Dropbox.TeamUploadApiRateLimitValueUnlimited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamUploadApiRateLimitValueUnlimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUploadApiRateLimitValueUnlimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlimited
    }
}
