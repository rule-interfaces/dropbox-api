import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperExternalViewAllow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperExternalViewAllow.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperExternalViewAllow
        }

        private init(tag: Dropbox.TeamLogEventTypePaperExternalViewAllow.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperExternalViewAllow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperExternalViewAllow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperExternalViewAllow = "paper_external_view_allow"
    }
}
