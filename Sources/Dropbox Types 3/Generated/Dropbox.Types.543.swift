import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperAdminExportStart: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperAdminExportStart.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperAdminExportStart
        }

        private init(tag: Dropbox.TeamLogEventTypePaperAdminExportStart.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperAdminExportStart.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperAdminExportStart {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperAdminExportStart = "paper_admin_export_start"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeCollectionShare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeCollectionShare.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .collectionShare
        }

        private init(tag: Dropbox.TeamLogEventTypeCollectionShare.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeCollectionShare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeCollectionShare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collectionShare = "collection_share"
    }
}
