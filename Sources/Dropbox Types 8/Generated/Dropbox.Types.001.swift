public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertiesSearchResult: Hashable, Sendable, JSON.Coded {
        public var matches: [Dropbox.FilePropertiesPropertiesSearchMatch]
        public var cursor: String?

        public init(matches: [Dropbox.FilePropertiesPropertiesSearchMatch], cursor: String? = nil) {
            self.matches = matches
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesGetTemplateResult: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var fields: [Dropbox.FilePropertiesPropertyFieldTemplate]
        public var name: String

        public init(description: String, fields: [Dropbox.FilePropertiesPropertyFieldTemplate], name: String) {
            self.description = description
            self.fields = fields
            self.name = name
        }
    }
}
