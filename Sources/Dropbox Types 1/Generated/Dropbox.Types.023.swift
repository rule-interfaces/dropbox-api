import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesTemplateFilterFilterSome: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesTemplateFilterFilterSome.Tag
        public var filterSome: [String]

        public init(filterSome: [String]) {
            self.filterSome = filterSome
            self.tag = .filterSome
        }

        private init(tag: Dropbox.FilePropertiesTemplateFilterFilterSome.Tag, filterSome: [String]) {
            self.tag = tag
            self.filterSome = filterSome
        }
    }
}

extension Dropbox.FilePropertiesTemplateFilterFilterSome.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesTemplateFilterFilterSome {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filterSome = "filter_some"
    }
}
