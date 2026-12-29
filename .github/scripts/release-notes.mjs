import { sign } from "node:crypto";
import { readFileSync } from "node:fs";

// See docs/adr/0004-testflight-release-notes.md

const { ASC_KEY_P8, ASC_KEY_ID, ASC_ISSUER_ID, BUILD_NUMBER } = process.env;

const encode = (value) =>
  Buffer.from(JSON.stringify(value)).toString("base64url");
const header = { alg: "ES256", kid: ASC_KEY_ID, typ: "JWT" };
const exp = Math.floor(Date.now() / 1000) + 600;
const claims = { iss: ASC_ISSUER_ID, exp, aud: "appstoreconnect-v1" };
const unsigned = `${encode(header)}.${encode(claims)}`;
const key = { key: ASC_KEY_P8, dsaEncoding: "ieee-p1363" };
const signature = sign("sha256", Buffer.from(unsigned), key);
const token = `${unsigned}.${signature.toString("base64url")}`;

async function apple(method, path, data) {
  const response = await fetch(`https://api.appstoreconnect.apple.com/v1/${path}`, {
    method,
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: data && JSON.stringify({ data }),
  });
  if (!response.ok) throw new Error(`${response.status}: ${await response.text()}`);
  return response.json();
}

const unsafe = /\p{Emoji}\uFE0F\u20E3?|\p{Emoji_Presentation}|[\u200D<]/gu;
const changes = readFileSync(0, "utf8").normalize("NFC").replace(unsafe, "");
const notesText = `Hear ye! Fresh tidings from the forge!\n\n${changes || "Nothing new since the last build."}`;
const firstBytes = Buffer.from(notesText).subarray(0, 4000);
const whatsNew = new TextDecoder().decode(firstBytes, { stream: true });

const type = "betaBuildLocalizations";
const builds = await apple("GET", `builds?filter[version]=${BUILD_NUMBER}&include=${type}`);
if (builds.data.length !== 1) {
  throw new Error(`Found ${builds.data.length} builds numbered ${BUILD_NUMBER}.`);
}
const [notes] = builds.included ?? [];
if (notes) {
  await apple("PATCH", `${type}/${notes.id}`, { type, id: notes.id, attributes: { whatsNew } });
} else {
  await apple("POST", type, {
    type,
    attributes: { locale: "en-US", whatsNew },
    relationships: { build: { data: { type: "builds", id: builds.data[0].id } } },
  });
}
