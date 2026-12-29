import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionEnableViewerInfo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionEnableViewerInfo.Tag

        public init() {
            self.tag = .enableViewerInfo
        }

        private init(tag: Dropbox.SharingFolderActionEnableViewerInfo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionEnableViewerInfo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionEnableViewerInfo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enableViewerInfo = "enable_viewer_info"
    }
}
