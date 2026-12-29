#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dropbox
    import Dropbox_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origin of Dropbox`() {
            Self.record("Dropbox.origin()", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Dropbox.origin())
                } catch {}
            }
        }

        @Test
        func `Client with the access token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.dropboxapi.com")
            let token: Dropbox.Token = "sl.token"
            Self.record("Dropbox.client(at:token:as:in:over:)", expected: 19) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Dropbox.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
