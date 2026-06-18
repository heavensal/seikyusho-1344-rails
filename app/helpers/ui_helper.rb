module UiHelper
  def card_class
    "rounded-xl border border-zinc-800 bg-zinc-900/60 p-4 shadow-sm backdrop-blur-sm sm:p-6"
  end

  def field_class
    "w-full rounded-lg border border-zinc-700 bg-zinc-950 px-3 py-2 text-sm text-zinc-100 placeholder-zinc-500 focus:border-zinc-400 focus:outline-none focus:ring-1 focus:ring-zinc-400/40"
  end

  def input_class
    "mt-1 #{field_class}"
  end

  def label_class
    "block text-sm font-medium text-zinc-300"
  end

  def table_wrapper_class
    "overflow-x-auto rounded-xl border border-zinc-800 bg-zinc-900/60 shadow-sm"
  end

  def table_class
    "min-w-full divide-y divide-zinc-800 text-sm"
  end

  def table_head_class
    "bg-zinc-900/90 text-left text-xs uppercase tracking-wide text-zinc-500"
  end

  def table_row_class
    "hover:bg-zinc-800/40 transition-colors"
  end

  def page_header_class
    "mb-4 flex flex-col gap-3 sm:mb-6 sm:flex-row sm:items-center sm:justify-between"
  end

  def link_muted_class
    "text-zinc-400 hover:text-zinc-200 transition-colors"
  end

  def link_accent_class
    "font-medium text-zinc-200 hover:text-white underline-offset-2 hover:underline"
  end
end
