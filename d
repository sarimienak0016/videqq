export async function onRequest(context) {
  const { params, request } = context;
  const id = params.id;
  const host = request.headers.get('host') || 'videyvid.fun';
  const siteUrl = `https://${host}/d/${id}`;
  const playerUrl = `https://${host}/player/${id}`;
  const thumb = `https://${host}/thumbs/placeholder.jpg`;

  const html = `<!doctype html>
  <html lang="id">
  <head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width,initial-scale=1"/>
    <title>Video ${id}</title>

    <!-- Open Graph -->
    <meta property="og:title" content="Video ${id}" />
    <meta property="og:description" content="Lihat video ${id}" />
    <meta property="og:image" content="${thumb}" />
    <meta property="og:url" content="${siteUrl}" />

    <!-- Twitter Player Card -->
    <meta name="twitter:card" content="player" />
    <meta name="twitter:title" content="Video ${id}" />
    <meta name="twitter:description" content="Lihat video ${id}" />
    <meta name="twitter:image" content="${thumb}" />
    <meta name="twitter:player" content="${playerUrl}" />
    <meta name="twitter:player:width" content="1280" />
    <meta name="twitter:player:height" content="720" />

    <link rel="canonical" href="${siteUrl}" />
  </head>
  <body>
    <h1>Video ${id}</h1>
    <p><a href="${playerUrl}">Buka player</a></p>
    <style>html,body{height:100%;margin:0}iframe{position:fixed;inset:0;border:0;width:100%;height:100%}</style>
    <iframe src="${playerUrl}" allow="autoplay; fullscreen" allowfullscreen></iframe>
  </body>
  </html>`;

  return new Response(html, {
    headers: { "content-type": "text/html; charset=utf-8" }
  });
}
