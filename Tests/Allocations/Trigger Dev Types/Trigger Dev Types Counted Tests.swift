#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Testing
    import Trigger_Dev_Types

    extension Allocations {
        @Test
        func `A choice read from a stream of JSON`() {
            let alternatives = TriggerDev.Alternatives<Bool>(read: { _ in true }, write: { _ throws(JSON.Error) in try JSON.coder.parse("true") })
            let bytes: [Byte] = "true".utf8.map(Byte.init(bitPattern:))
            Self.record("TriggerDev.Alternatives.parse(_:)", expected: 0) {
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do throws(JSON.Error) {
                    Benchmark.consume(try alternatives.parse(&events))
                } catch {}
            }
        }
    }
#endif
