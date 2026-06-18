module NavigationHelper
  def nav_link_class(path)
    base = "block rounded-lg px-3 py-2.5 text-sm font-medium transition"
    if current_page?(path) || (path != root_path && request.path.start_with?(path.to_s))
      "#{base} bg-zinc-800 text-zinc-100 ring-1 ring-inset ring-zinc-400/40 shadow-[0_0_12px_rgba(212,212,216,0.08)]"
    else
      "#{base} text-zinc-400 hover:bg-zinc-800/60 hover:text-zinc-200"
    end
  end

  def primary_button_class
    [
      "inline-flex items-center justify-center rounded-lg px-4 py-2 text-sm font-semibold",
      "bg-gradient-to-r from-zinc-300 via-zinc-200 to-zinc-400 text-zinc-900",
      "shadow-sm ring-1 ring-zinc-400/50",
      "hover:from-zinc-200 hover:via-zinc-100 hover:to-zinc-300",
      "focus:outline-none focus:ring-2 focus:ring-zinc-400/60"
    ].join(" ")
  end

  def secondary_button_class
    [
      "inline-flex items-center justify-center rounded-lg border px-4 py-2 text-sm font-medium",
      "border-zinc-600 bg-zinc-900 text-zinc-200",
      "hover:border-zinc-400 hover:bg-zinc-800",
      "focus:outline-none focus:ring-2 focus:ring-zinc-500/40"
    ].join(" ")
  end

  def nav_logout_button_class
    "w-full rounded-lg px-3 py-2.5 text-left text-sm text-zinc-400 hover:bg-zinc-800 hover:text-zinc-200"
  end
end
