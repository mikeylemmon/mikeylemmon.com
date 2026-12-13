const immutable = [{ key: 'Cache-Control', value: 'public, max-age=31536000, immutable' }]
const noCache = [{ key: 'Cache-Control', value: 'no-cache' }]

/** The Pond's static exports in public/ (see README): /currents is the Currents submission's, /pond-1
 *  the Pond's own line from v2. */
const POND_PAGES = ['/currents', '/pond-1']

/** @type {import('next').NextConfig} */
const nextConfig = {
	// Next serves no directory index from public/. /currents/ needs no rule of its own: Next redirects it
	// to /currents before any rewrite (and the same for /pond-1/).
	async rewrites() {
		return POND_PAGES.map((p) => ({ source: p, destination: `${p}/index.html` }))
	},
	// headers match the requested path, not the rewrite's destination
	async headers() {
		return POND_PAGES.flatMap((p) => [
			// both trees name their files by content hash
			{ source: `${p}/_expo/static/:path*`, headers: immutable },
			{ source: `${p}/assets/:path*`, headers: immutable },
			{ source: p, headers: noCache },
			{ source: `${p}/index.html`, headers: noCache },
		])
	},
}

module.exports = nextConfig
