import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsExportDownloaded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsExportDownloaded.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsExportDownloaded
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsExportDownloaded.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsExportDownloaded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsExportDownloaded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsExportDownloaded = "legal_holds_export_downloaded"
    }
}
