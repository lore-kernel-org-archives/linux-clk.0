Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420427;
	b=uTAwN9m4v0tqF1sAF1moHMGcyZZ/OeaYPuN9TlreC66jjyurER6xNHg8KANanzvBhUzX
	 PolfJ0DUQ4RB/AIhJ8kbchGWXAIXGpCwXWmk+0qKHn2rnpEKTneTkygmQE7CtdeOAPuRg
	 wP1d+lcIJceTlXss+J5xGNx8dnbbcBqSULLvff9+dG4svD5KEt6yilSthgZydswN3mN6g
	 CM6nc3Qt10H4kV5Cwz6SZ3xdrDz8s0xzYTyMO1HvzjRyDOTtLx+ud5vaZ1hVjCqARGow3
	 dxi1ZELj19fe8go5BS/bfEwPtCzLKoCO2raKCzKiQIzmU3fsxtI5p3RBqx6Xk1yZLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bH4kp4/WDpPgjZSeQEDFI8KJ73Id6bpeQEw7OcqlvYg=;
	b=Bw+huujSGKma0iDEkaE0wFHwbxHF5zVw+xK+YEtw4U3FnR1UsW+p2e7JRiJ3S37wM/rx
	 Z79k3Y3gZhMr4qCKNhXOMaZdMxdzkkaxi63b7Sr+OgqY+2M2RdP1teJEr0xLmjMt2okyT
	 G1/8J3x5zgfkY2gSlaqbQZ+vFK62LvQHNA8B43G0tC49cnbfrxE9jMAHb5StS+2zU94xI
	 W+XRZq/X6oLd1HKbxMzjG80u9TBFynqsvqzPWcG+V+0YKgLxMBDDpWNvlgUzTXxCO5tsS
	 +keTfIxd2ZnYLpC4493NEiGuEbJ5iLkbtZSHSsJklhSMoBqAAwo/qbNzoEry3p/uptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gWB/lorE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC21606A32D;
	Fri,  4 Dec 2026 21:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWB/lorE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C394E1F00A17;
	Fri,  4 Dec 2026 21:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420427;
	bh=bH4kp4/WDpPgjZSeQEDFI8KJ73Id6bpeQEw7OcqlvYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gWB/lorEUkScQuZy2hy5QwhVNk/UXevCqNbw78YmxioC72Nljg+bU/nalP4zN8lLL
	 F4RrEcYkah89+ERjyO9b8+RurkH/27fiL034V1eH5Pt99oaEF4q7pzhQqdSEsFnQYh
	 Wlcc1oSapTRje1rLgD19IWqFv5/MwiC7iF9h72Qi7c5ljsnfSWZIIF8uNlIVXEER+4
	 5PGLVnvX9Dzbsm7a1v6aUAqRNjuGBStrCRvjhWeNv2EtdM7qg5BmMQOwheIdb7jmS/
	 Uq8dNdPCa76iXMhwrNZJNZeGyLeOM/nvbBJN8IwpH7PPmrmZpm5ffMwwGUY+MhhYdG
	 bzz2TDXvvx7hg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Demeter Barna <me@fromdisposition.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: (subset) [PATCH 0/7] arm64: dts: qcom: sm8350: Add SoundWire and LPASS
Date: Fri,  4 Dec 2026 15:39:49 -0600
Message-ID: <179642032004.1328189.11892719310973304939.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104-b4-sm8350-sound-v1-0-4c872df294fa@fromdisposition.org>
References: <20261104-b4-sm8350-sound-v1-0-4c872df294fa@fromdisposition.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Wed, 04 Nov 2026 18:07:08 +0000, Demeter Barna wrote:
> SM8350 has the ADSP audio services in its dtsi but none of the LPASS
> codec macros or SoundWire controllers, so boards can't describe their
> codecs and DMICs yet. This series adds the RX, TX and VA macros with
> their SoundWire controllers, and the SM8350 sound card compatible.
> 
> Patches 1-2 go through clk, 3-5 and 7 through ASoC, 6 through qcom
> arm64. The macros use the data the drivers already have: RX that of
> SM8250, TX that of SM8450, VA that of SC7280.
> 
> [...]

Applied, thanks!

[1/7] dt-bindings: clock: qcom,sc8280xp-lpasscc: Add SM8350 LPASS audio CSR
      commit: c9f4f015ed3ca4a6c68706784d23b6291e679f78
[2/7] clk: qcom: lpassaudiocc-sc7280: Add SM8350 audio CSR resets
      commit: 59f859363ec1bd4f1a743ef601d31f9337a2a6a9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
