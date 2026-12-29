import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccessMethodLogInfoApi: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccessMethodLogInfoApi.Tag
        public var requestId: String

        public init(requestId: String) {
            self.requestId = requestId
            self.tag = .api
        }

        private init(tag: Dropbox.TeamLogAccessMethodLogInfoApi.Tag, requestId: String) {
            self.tag = tag
            self.requestId = requestId
        }
    }
}

extension Dropbox.TeamLogAccessMethodLogInfoApi.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccessMethodLogInfoApi {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}
