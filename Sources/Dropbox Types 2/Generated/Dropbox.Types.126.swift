import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFilePreview: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFilePreview.Tag

        public init() {
            self.tag = .filePreview
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFilePreview.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFilePreview.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFilePreview {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePreview = "file_preview"
    }
}
