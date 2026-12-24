#if Flate
    public import ISO
    public import ISO_32000
    public import ISO_32000_12_Interactive_features
    public import IETF_RFC_1950

    extension ISO.`32000`.`2`.StreamCompression {

        public static let flate = ISO.`32000`.`2`.StreamCompression { input, output in
            IETF.RFC.`1950`.compress(input, into: &output)
        }

        public static func flate(level: IETF.RFC.`1951`.Level) -> ISO.`32000`.`2`.StreamCompression {
            ISO.`32000`.`2`.StreamCompression { input, output in
                IETF.RFC.`1950`.compress(input, into: &output, level: level)
            }
        }
    }

    extension ISO.`32000`.`2`.Writer {

        public static func flate(level: IETF.RFC.`1951`.Level = .balanced) -> ISO.`32000`.`2`.Writer {
            ISO.`32000`.`2`.Writer(compression: .flate(level: level))
        }
    }
#endif
