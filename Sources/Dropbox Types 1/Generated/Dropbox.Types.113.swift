import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureUploadApiRateLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureUploadApiRateLimit.Tag

        public init() {
            self.tag = .uploadApiRateLimit
        }

        private init(tag: Dropbox.TeamFeatureUploadApiRateLimit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamFeatureUploadApiRateLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureUploadApiRateLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uploadApiRateLimit = "upload_api_rate_limit"
    }
}
