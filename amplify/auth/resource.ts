import { defineAuth } from '@aws-amplify/backend';

/**
 * Define and configure your auth resource
 * @see https://docs.amplify.aws/gen2/build-a-backend/auth
 */
//export const auth = defineAuth({
//  loginWith: {
//    email: true,
//  },
//});

import { referenceAuth } from "@aws-amplify/backend";

export const auth = referenceAuth({
  userPoolId: "us-east-1_jgSs2yWmt",
  userPoolClientId: "j68drkfnc5dsfh46q2b77ef53",
  identityPoolId: "us-east-1:8581df7e-519c-4e41-a520-d03661f5e4c3",
  //authRoleArn: "arn:aws:iam::123456789012:role/your-auth-role",
  //unauthRoleArn: "arn:aws:iam::123456789012:role/your-unauth-role",
  // optional: groups, access(...)
});

