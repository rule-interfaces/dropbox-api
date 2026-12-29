public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertyFieldTemplateRequest: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var type: Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString

        public init(description: String, name: String, type: Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString) {
            self.description = description
            self.name = name
            self.type = type
        }
    }
}
