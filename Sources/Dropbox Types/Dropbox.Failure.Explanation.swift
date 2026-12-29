public import JSON

extension Dropbox.Failure {
    @frozen public struct Explanation: Hashable, Sendable {
        public var code: String?
        public var reason: String?

        public init(code: String? = nil, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension Dropbox.Failure.Explanation {
    public init(_ json: JSON) {
        self.init(
            code: Self.code(of: json["error"]),
            reason: Self.text(json["user_message"]["text"]) ?? Self.text(json["error_summary"])
        )
    }

    public var json: JSON {
        var members: [(String, JSON)] = []
        members.reserveCapacity(2)
        if let reason { members.append(("error_summary", .string(reason))) }
        if let code { members.append(("error", Self.error(of: code.split(separator: "/").map(String.init)))) }
        return .object(members)
    }

    private static func text(_ json: JSON?) -> String? { String(json) }

    private static func code(of error: JSON) -> String? {
        var tags: [String] = []
        var held = error[".tag"].isNull ? error["reason"] : error
        while let tag = text(held[".tag"]) {
            tags.append(tag)
            held = held[tag]
        }
        return tags.isEmpty ? nil : tags.joined(separator: "/")
    }

    private static func error(of tags: [String]) -> JSON {
        var error: JSON?
        for tag in tags.reversed() {
            error = .object([(".tag", .string(tag))] + (error.map { [(tag, $0)] } ?? []))
        }
        return error ?? .object([])
    }
}
