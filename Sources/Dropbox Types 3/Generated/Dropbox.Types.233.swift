import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseFileView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseFileView.Tag

        public init() {
            self.tag = .showcaseFileView
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseFileView.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseFileView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseFileView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileView = "showcase_file_view"
    }
}
