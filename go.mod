module McQueens_Tea_Cup

go 1.26.0

require (
	//github.com/Duke40199/sega-idac-client v0.0.0-00010101000000-000000000000
	github.com/PuerkitoBio/goquery v1.12.0
	github.com/bwmarrin/discordgo v0.29.0
	github.com/google/uuid v1.6.0
	github.com/joho/godotenv v1.5.1
	github.com/lib/pq v1.10.9
	golang.org/x/text v0.42.0
	google.golang.org/grpc v1.85.0
)
require github.com/Duke40199/sega-idac-client v0.0.0-20261111100026-9cf6d5c05d67


require (
	github.com/andybalholm/cascadia v1.3.3 // indirect
	github.com/gorilla/websocket v1.4.2 // indirect
	github.com/grpc-ecosystem/grpc-gateway/v2 v2.20.0 // indirect
	golang.org/x/crypto v0.57.0 // indirect
	golang.org/x/net v0.60.0 // indirect
	golang.org/x/sys v0.49.0 // indirect
	google.golang.org/genproto/googleapis/api v0.0.0-20260817212433-ac3dfec99bb1 // indirect
	google.golang.org/genproto/googleapis/rpc v0.0.0-20260817212433-ac3dfec99bb1 // indirect
	google.golang.org/protobuf v1.36.12 // indirect
)

// LOCAL DEV ONLY — do not deploy with this in place. It resolves the dependency
// to a sibling checkout so the repo builds before the first tag is published.
// Go-live: publish/tag sega-idac-client, then:
//   go mod edit -dropreplace=github.com/Duke40199/sega-idac-client
//   go get github.com/Duke40199/sega-idac-client@v0.1.0
// (and set GOPRIVATE=github.com/Duke40199/* for the private module).
//replace github.com/Duke40199/sega-idac-client => ../sega-idac-client
