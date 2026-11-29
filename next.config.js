const immutable = [{ key: 'Cache-Control', value: 'public, max-age=31536000, immutable' }]
const noCache = [{ key: 'Cache-Control', value: 'no-cache' }]

/** @type {import('next').NextConfig} */
const nextConfig = {
	// Pond 1 is a static export in public/currents/ (see README). Next serves no directory index from public/.
	// /currents/ needs no rule of its own: Next redirects it to /currents before any rewrite.
	async rewrites() {
		return [{ source: '/currents', destination: '/currents/index.html' }]
	},
	// headers match the requested path, not the rewrite's destination
	async headers() {
		return [
			// both trees name their files by content hash
			{ source: '/currents/_expo/static/:path*', headers: immutable },
			{ source: '/currents/assets/:path*', headers: immutable },
			{ source: '/currents', headers: noCache },
			{ source: '/currents/index.html', headers: noCache },
		]
	},
}

module.exports = nextConfig
