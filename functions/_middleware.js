   export async function onRequest(context) {
     const { request, env, next } = context;
     const users = JSON.parse(env.SITE_USERS);

     const authHeader = request.headers.get("Authorization") || "";
     const [, encoded] = authHeader.split(" ");
     const decoded = encoded ? atob(encoded) : "";
     const [user, pass] = decoded.split(":");

     if (!user || users[user] !== pass) {
       return new Response("Authentication required", {
         status: 401,
         headers: { "WWW-Authenticate": 'Basic realm="Restricted"' },
       });
     }

     return next();
   }
