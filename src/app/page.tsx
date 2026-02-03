export default function Home() {
  return (
    <main className="min-h-screen bg-gradient-to-b from-slate-900 to-slate-800">
      <div className="container mx-auto px-4 py-16">
        <div className="text-center">
          <h1 className="text-4xl font-bold text-white mb-4">
            Incline
          </h1>
          <p className="text-xl text-slate-300 mb-8">
            Lead Generation for Commercial Insurance Brokers in Texas
          </p>
          <div className="inline-flex items-center gap-2 px-4 py-2 bg-slate-700/50 rounded-lg text-slate-400 text-sm">
            <span className="w-2 h-2 bg-green-500 rounded-full animate-pulse"></span>
            Project initialized — Ready for development
          </div>
        </div>

        <div className="mt-16 grid md:grid-cols-3 gap-6 max-w-4xl mx-auto">
          <div className="bg-slate-800/50 border border-slate-700 rounded-lg p-6">
            <h2 className="text-lg font-semibold text-white mb-2">Leads</h2>
            <p className="text-slate-400 text-sm">
              Collect and store business filings from Texas Secretary of State
            </p>
          </div>
          <div className="bg-slate-800/50 border border-slate-700 rounded-lg p-6">
            <h2 className="text-lg font-semibold text-white mb-2">Scoring</h2>
            <p className="text-slate-400 text-sm">
              AI-powered scoring to prioritize high-value prospects
            </p>
          </div>
          <div className="bg-slate-800/50 border border-slate-700 rounded-lg p-6">
            <h2 className="text-lg font-semibold text-white mb-2">Dashboard</h2>
            <p className="text-slate-400 text-sm">
              Track and manage leads through your sales pipeline
            </p>
          </div>
        </div>
      </div>
    </main>
  );
}
