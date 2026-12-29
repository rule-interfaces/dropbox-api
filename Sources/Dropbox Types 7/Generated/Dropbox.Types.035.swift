public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertiesSearchMatch: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isDeleted: Bool
        public var path: String
        public var propertyGroups: [Dropbox.FilePropertiesPropertyGroup]

        public init(id: String, isDeleted: Bool, path: String, propertyGroups: [Dropbox.FilePropertiesPropertyGroup]) {
            self.id = id
            self.isDeleted = isDeleted
            self.path = path
            self.propertyGroups = propertyGroups
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertyFieldTemplate: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var type: Dropbox.FilePropertiesPropertyFieldTemplatePropertyType

        public init(description: String, name: String, type: Dropbox.FilePropertiesPropertyFieldTemplatePropertyType) {
            self.description = description
            self.name = name
            self.type = type
        }
    }
}
