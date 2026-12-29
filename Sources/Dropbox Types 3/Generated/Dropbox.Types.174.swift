import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy.Tag

        public init() {
            self.tag = .sharedContentChangeViewerInfoPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeViewerInfoPolicy = "shared_content_change_viewer_info_policy"
    }
}
