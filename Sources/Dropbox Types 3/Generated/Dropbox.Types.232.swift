import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseFileRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseFileRemoved.Tag

        public init() {
            self.tag = .showcaseFileRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseFileRemoved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseFileRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseFileRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileRemoved = "showcase_file_removed"
    }
}
