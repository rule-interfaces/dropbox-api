import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentChangeViewerInfoPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentChangeViewerInfoPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentChangeViewerInfoPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentChangeViewerInfoPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeViewerInfoPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeViewerInfoPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeViewerInfoPolicy = "shared_content_change_viewer_info_policy"
    }
}
