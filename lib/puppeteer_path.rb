module PuppeteerPath
  class << self
    def executable
      @executable ||= resolve_executable
    end

    private

      def resolve_executable
        script = Rails.root.join("script/puppeteer_executable_path.cjs")
        unless script.exist?
          raise "Puppeteer introuvable. Exécutez : npm install"
        end

        path = `node #{script}`.strip
        raise "Chemin Chromium Puppeteer vide. Exécutez : npm install" if path.blank?
        raise "Chromium introuvable : #{path}" unless File.exist?(path)

        path
      end
  end
end
