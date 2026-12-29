import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccessMethodLogInfoContentManager: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccessMethodLogInfoContentManager.Tag
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
            self.tag = .contentManager
        }

        private init(tag: Dropbox.TeamLogAccessMethodLogInfoContentManager.Tag, sessionId: String?) {
            self.tag = tag
            self.sessionId = sessionId
        }
    }
}

extension Dropbox.TeamLogAccessMethodLogInfoContentManager.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccessMethodLogInfoContentManager {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentManager = "content_manager"
    }
}
