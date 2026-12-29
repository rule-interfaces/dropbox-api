import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionDisableViewerInfo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionDisableViewerInfo.Tag

        public init() {
            self.tag = .disableViewerInfo
        }

        private init(tag: Dropbox.SharingFileActionDisableViewerInfo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionDisableViewerInfo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionDisableViewerInfo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disableViewerInfo = "disable_viewer_info"
    }
}
