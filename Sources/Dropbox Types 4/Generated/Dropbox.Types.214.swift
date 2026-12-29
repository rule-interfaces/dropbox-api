import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseView.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseView
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseView.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseView = "showcase_view"
    }
}
