import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentView.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentView
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentView.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentView = "shared_content_view"
    }
}
