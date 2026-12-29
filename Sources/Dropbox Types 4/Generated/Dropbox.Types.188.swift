import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShmodelDisableDownloads: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShmodelDisableDownloads.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .shmodelDisableDownloads
        }

        private init(tag: Dropbox.TeamLogEventTypeShmodelDisableDownloads.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShmodelDisableDownloads.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShmodelDisableDownloads {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelDisableDownloads = "shmodel_disable_downloads"
    }
}
