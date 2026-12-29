import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionDisableViewerInfo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionDisableViewerInfo.Tag

        public init() {
            self.tag = .disableViewerInfo
        }

        private init(tag: Dropbox.SharingFolderActionDisableViewerInfo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionDisableViewerInfo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionDisableViewerInfo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disableViewerInfo = "disable_viewer_info"
    }
}
