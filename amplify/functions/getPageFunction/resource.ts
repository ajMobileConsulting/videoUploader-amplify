import { defineFunction, secret } from "@aws-amplify/backend";

export const getPageFunction = defineFunction({
    name: 'getPageFunction',
    entry: './handler.ts',
    timeoutSeconds: 15, // ⬅️ increase timeout (default is 3)
    environment: {
        API_ENDPOINT: "https://staging.beadformations.com/wp-json/wp/v2/pages/",
        JWT_TOKEN: secret("WP_JWT")
    }
});

/*
,
      bundling: {
    nodeModules: ['cheerio'], // ✅ ensure cheerio is bundled
    externalModules: [],      // ✅ don’t exclude anything
  },
  */