import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesTemplateFilterFilterNone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesTemplateFilterFilterNone.Tag

        public init() {
            self.tag = .filterNone
        }

        private init(tag: Dropbox.FilePropertiesTemplateFilterFilterNone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesTemplateFilterFilterNone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesTemplateFilterFilterNone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filterNone = "filter_none"
    }
}
