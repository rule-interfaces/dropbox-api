import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesTemplateFilterBaseFilterSome: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesTemplateFilterBaseFilterSome.Tag
        public var filterSome: [String]

        public init(filterSome: [String]) {
            self.filterSome = filterSome
            self.tag = .filterSome
        }

        private init(tag: Dropbox.FilePropertiesTemplateFilterBaseFilterSome.Tag, filterSome: [String]) {
            self.tag = tag
            self.filterSome = filterSome
        }
    }
}

extension Dropbox.FilePropertiesTemplateFilterBaseFilterSome.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesTemplateFilterBaseFilterSome {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filterSome = "filter_some"
    }
}
