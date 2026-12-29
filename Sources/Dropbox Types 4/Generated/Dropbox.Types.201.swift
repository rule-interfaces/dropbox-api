import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseFileView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseFileView.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseFileView
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseFileView.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseFileView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseFileView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileView = "showcase_file_view"
    }
}
