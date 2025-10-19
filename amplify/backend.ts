import { defineBackend } from '@aws-amplify/backend';
import { auth } from './auth/resource';
import { data } from './data/resource';
import { storage } from "./storage/resource";

import { wpAuth } from "./functions/wpAuth/resource";
import { getPageFunction } from './functions/getPageFunction/resource';

const backend = defineBackend({
  auth,
  data,
  storage,
  wpAuth,
  getPageFunction
});

const httpDataSource = backend.data.addHttpDataSource(
  "BeadFormations",
  "https://staging.beadformations.com"
);