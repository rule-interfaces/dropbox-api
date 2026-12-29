import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShmodelEnableDownloads: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShmodelEnableDownloads.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .shmodelEnableDownloads
        }

        private init(tag: Dropbox.TeamLogEventTypeShmodelEnableDownloads.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShmodelEnableDownloads.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShmodelEnableDownloads {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelEnableDownloads = "shmodel_enable_downloads"
    }
}
