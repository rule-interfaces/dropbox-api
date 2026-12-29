import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperExternalViewAllow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperExternalViewAllow.Tag

        public init() {
            self.tag = .paperExternalViewAllow
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperExternalViewAllow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperExternalViewAllow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperExternalViewAllow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperExternalViewAllow = "paper_external_view_allow"
    }
}
