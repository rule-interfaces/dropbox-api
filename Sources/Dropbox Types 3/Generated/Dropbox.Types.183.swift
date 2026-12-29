import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentRequestAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentRequestAccess.Tag

        public init() {
            self.tag = .sharedContentRequestAccess
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentRequestAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRequestAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRequestAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRequestAccess = "shared_content_request_access"
    }
}
