import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperChangePolicy.Tag

        public init() {
            self.tag = .paperChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangePolicy = "paper_change_policy"
    }
}
