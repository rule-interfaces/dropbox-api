public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilePropertiesTemplateFilter: Hashable, Sendable, JSON.Coded {
        indirect case filterSome(Dropbox.FilePropertiesTemplateFilterFilterSome)
        indirect case filterNone(Dropbox.FilePropertiesTemplateFilterFilterNone)
        case other(JSON)
    }
}

extension Dropbox.FilePropertiesTemplateFilter {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("filter_some") { return .filterSome(try Dropbox.FilePropertiesTemplateFilterFilterSome.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("filter_none") { return .filterNone(try Dropbox.FilePropertiesTemplateFilterFilterNone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filterSome(let value): try Dropbox.FilePropertiesTemplateFilterFilterSome.coder.json(value)
                case .filterNone(let value): try Dropbox.FilePropertiesTemplateFilterFilterNone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
