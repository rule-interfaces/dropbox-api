import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperExternalViewForbid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperExternalViewForbid.Tag

        public init() {
            self.tag = .paperExternalViewForbid
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperExternalViewForbid.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperExternalViewForbid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperExternalViewForbid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperExternalViewForbid = "paper_external_view_forbid"
    }
}
