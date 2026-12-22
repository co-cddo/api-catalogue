require "fetcher"

RSpec.describe FetcherService do
  let(:primary_fetcher) { instance_double(Fetcher, "v1") }
  let(:fallback_fetcher) { instance_double(Fetcher, "v2") }

  describe "#fetch" do
    it "delegates to a configured fetcher" do
      allow(primary_fetcher).to receive(:fetch).with(any_args)
      fetcher_service = described_class.new([primary_fetcher])
      expect(primary_fetcher).to receive(:fetch).with("https://www.example.com")
      fetcher_service.fetch("https://www.example.com")
    end

    it "only goes to fetcher2 if fetcher1 raises an error" do
      allow(primary_fetcher).to receive(:fetch).with(any_args).and_raise VersionNotSupportedError
      allow(fallback_fetcher).to receive(:fetch).with(any_args)
      fetcher_service = described_class.new([primary_fetcher, fallback_fetcher])

      expect(primary_fetcher).to receive(:fetch).with("https://www.example.com")
      expect(fallback_fetcher).to receive(:fetch).with("https://www.example.com")

      fetcher_service.fetch("https://www.example.com")
    end

    it "returns the list of APIs when the fetcher succeeds" do
      apis = double
      allow(primary_fetcher).to receive(:fetch).with(any_args).and_return apis
      allow(fallback_fetcher).to receive(:fetch).with(any_args)
      fetcher_service = described_class.new([primary_fetcher, fallback_fetcher])

      expect(fetcher_service.fetch("https://www.example.com")).to eq apis
    end

    it "bubbles up a TemporaryError if one is raised" do
      allow(primary_fetcher).to receive(:fetch).with(any_args).and_raise TemporaryError
      fetcher_service = described_class.new([primary_fetcher])

      expect { fetcher_service.fetch("https://www.example.com") }.to raise_error TemporaryError
    end

    it "bubbles up a ClientError if one is raised" do
      allow(primary_fetcher).to receive(:fetch).with(any_args).and_raise ClientError
      fetcher_service = described_class.new([primary_fetcher])

      expect { fetcher_service.fetch("https://www.example.com") }.to raise_error ClientError
    end

    it "raises a ClientError if we weren't able to successfully fetch anything" do
      allow(primary_fetcher).to receive(:fetch).with(any_args).and_raise VersionNotSupportedError
      allow(fallback_fetcher).to receive(:fetch).with(any_args).and_raise VersionNotSupportedError
      fetcher_service = described_class.new([primary_fetcher, fallback_fetcher])

      expect { fetcher_service.fetch("https://www.example.com") }.to raise_error ClientError
    end
  end
end
