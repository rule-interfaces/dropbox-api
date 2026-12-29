public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingTooManyMountsError: Hashable, Sendable, JSON.Coded {
        indirect case totalMountsExceeded(Dropbox.SharingTooManyMountsErrorTotalMountsExceeded)
        indirect case homeMountsExceeded(Dropbox.SharingTooManyMountsErrorHomeMountsExceeded)
        indirect case treeSizeExceeded(Dropbox.SharingTooManyMountsErrorTreeSizeExceeded)
        case other(JSON)
    }
}

extension Dropbox.SharingTooManyMountsError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("total_mounts_exceeded") { return .totalMountsExceeded(try Dropbox.SharingTooManyMountsErrorTotalMountsExceeded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("home_mounts_exceeded") { return .homeMountsExceeded(try Dropbox.SharingTooManyMountsErrorHomeMountsExceeded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tree_size_exceeded") { return .treeSizeExceeded(try Dropbox.SharingTooManyMountsErrorTreeSizeExceeded.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .totalMountsExceeded(let value): try Dropbox.SharingTooManyMountsErrorTotalMountsExceeded.coder.json(value)
                case .homeMountsExceeded(let value): try Dropbox.SharingTooManyMountsErrorHomeMountsExceeded.coder.json(value)
                case .treeSizeExceeded(let value): try Dropbox.SharingTooManyMountsErrorTreeSizeExceeded.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
