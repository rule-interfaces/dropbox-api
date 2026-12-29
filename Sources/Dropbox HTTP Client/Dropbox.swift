#if HTTPClient
    public import Dropbox
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    import JSON

    extension Dropbox {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.dropboxapi.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Dropbox.Token,
            as member: Dropbox.Member? = nil,
            in root: Dropbox.Root? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            var fields = [IETF.RFC.`9110`.Field(name: .authorization, value: try .init(bearer.authorizationHeaderValue()))]
            fields.reserveCapacity(3)
            if let member { fields.append(.init(name: member.name, value: try .init(member.id))) }
            if let root { fields.append(.init(name: Dropbox.Root.name, value: try .init(Self.text(root)))) }
            let origins = Dropbox.origins.map { IETF.RFC.`3986`.URI(unchecked: $0) }
            return client.origin(origin, and: origins).prepared { [fields] request throws(HTTP.Client.Error) in
                guard !Self.isOpen(request.target) else { return request }
                var request = request
                for field in fields {
                    request.headers.remove(field.name)
                    request.headers.append(field)
                }
                return request
            }
        }

        private static func text(_ root: Dropbox.Root) throws(IETF.RFC.`9110`.Field.Error) -> String {
            var text: [UInt8] = []
            do throws(JSON.Error) {
                try JSON.coder.serialize(root.json, into: &text)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return String(decoding: text, as: UTF8.self)
        }

        private static func isOpen(_ target: IETF.RFC.`9110`.Target) -> Bool {
            guard case .resource(let address) = target, case .registeredName(let host)? = address.host else { return false }
            return host == "notify.dropboxapi.com"
        }
    }
#endif
