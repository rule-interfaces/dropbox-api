import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureValueUploadApiRateLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureValueUploadApiRateLimit.Tag
        public var uploadApiRateLimit: Dropbox.TeamUploadApiRateLimitValue

        public init(uploadApiRateLimit: Dropbox.TeamUploadApiRateLimitValue) {
            self.uploadApiRateLimit = uploadApiRateLimit
            self.tag = .uploadApiRateLimit
        }

        private init(tag: Dropbox.TeamFeatureValueUploadApiRateLimit.Tag, uploadApiRateLimit: Dropbox.TeamUploadApiRateLimitValue) {
            self.tag = tag
            self.uploadApiRateLimit = uploadApiRateLimit
        }
    }
}

extension Dropbox.TeamFeatureValueUploadApiRateLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureValueUploadApiRateLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uploadApiRateLimit = "upload_api_rate_limit"
    }
}
