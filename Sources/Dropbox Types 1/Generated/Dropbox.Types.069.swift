import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionEnableViewerInfo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionEnableViewerInfo.Tag

        public init() {
            self.tag = .enableViewerInfo
        }

        private init(tag: Dropbox.SharingFileActionEnableViewerInfo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionEnableViewerInfo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionEnableViewerInfo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enableViewerInfo = "enable_viewer_info"
    }
}
