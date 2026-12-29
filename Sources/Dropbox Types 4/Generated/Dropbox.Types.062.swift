import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperExternalViewForbid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperExternalViewForbid.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperExternalViewForbid
        }

        private init(tag: Dropbox.TeamLogEventTypePaperExternalViewForbid.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperExternalViewForbid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperExternalViewForbid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperExternalViewForbid = "paper_external_view_forbid"
    }
}
