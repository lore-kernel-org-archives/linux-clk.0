Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269741;
	b=ayl1+awJgMZIhn/9gf68VOy4usjXrAJF9Nae7mVKOjHXcYQJjWFr/fQbazc4euynK8Ht
	 GEFJIrcrJfa1JFxjRosJlvn4rdgs3dF4/nJpIiykFqp7IXbnoxeSJ/G1zI7R6QZ1zxAo7
	 58QfH84FRHL5HNHJBVgYBDS9YHHCKfOeuSlcGhTkc8ehdQ4PHS6ZLJV60rn34ZpwX8tav
	 oOs51I65vLD2P7a/NVvpu33FP4Gf6gQm74m/nZ72/nmH4EqTAJXNStOiCc8uDCa2+SpaU
	 pR+T08kUlrdwYzypjtTigPn/13pdwOBPNynh9NUT5SLxtv/D7u2mSS2zC05P65L6Bgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FEj7YyiLDEx6Rr6XB7ghFpLQh6fwjANFM2V81PZaigw=;
	b=GOiqZBv1rM3aaDDsDwxqLmpeD9Bivot+LLLz/hphIHkmR5NQ6QKIgocPKDahgMGoEmDQ
	 +TyiUbnhcHPXLgSHtdS3DrrHztizONxB2NoSNu4xLP9vaVjxsFWHb1mhMf4QcVNEWxalm
	 YR5IPOVbUt1priBomFCUPKdp+bOs4Ax6Hiwq4aLsrrk5FOtC4jsD0d4MLP67z8cTbDpPz
	 RdPS3wsFfIPwzYAQwasrYI+c/WyJEGwjyy5C08QeuuTKpANwLsP26c/ntwf7/sv9OgaPc
	 U5c+ZCOdE2UANeBh44kjR48AKsr6obX5NN26cqTnVxFY1DvPNO/FGq8mQ+/c8XshFzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsoL6rY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFECE606A6AC;
	Thu,  3 Dec 2026 03:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsoL6rY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6B21F0092A;
	Thu,  3 Dec 2026 03:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269741;
	bh=FEj7YyiLDEx6Rr6XB7ghFpLQh6fwjANFM2V81PZaigw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OsoL6rY85OiuWI0DEd/K2b2OBj4B6GAtMjOgnjZ7+m0JmDznwToGIHtjksv22BFmX
	 HoWXfCd6httXSx93/j6ILTYP89VIWvmjv5vOS5SS/ZK6JwU38+bprjlowynhvAZ/Mm
	 1dZhIOLLNgdxqRbClTnZv0mughLdLSSflldUxAf/JtodONHFFVBxYHCQX7vxuQ+pVz
	 dKkCn3sMH+uwId2BbxJQYTTl4i6GsdSuU68lIPMID8VZsVqpc/yADcUn3icrR2h6FU
	 615ubjLfVD0yHeIYn5q+O26VQaKhMdJp15JcxcILCcpsHeYF5XZvTZHY5oLhH1xC28
	 Bs32OGS5Dm0Bw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH v2 0/4] clk: qcom: Unify KConfig choices between clk, pinctrl and interconnect
Date: Wed,  2 Dec 2026 21:48:30 -0600
Message-ID: <179626972548.564856.5193784121649564090.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-qcom-kconfig-unify-v2-0-fe56c8fd15bf@oss.qualcomm.com>
References: <20261123-qcom-kconfig-unify-v2-0-fe56c8fd15bf@oss.qualcomm.com>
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


On Mon, 23 Nov 2026 08:38:10 +0100, Krzysztof Kozlowski wrote:
> Changes in v2:
> - Patch #4: Restrict msm8996 to arm64 only, a few more drivers for both
>   msm8996 and sar2130p
> - Link to v1: https://patch.msgid.link/20261122-qcom-kconfig-unify-v1-0-6abaa7faf1c9@oss.qualcomm.com
> 
> Recent commits adding defaults to clock, pinctrl and interconnect
> drivers left a options inconsistent between them, e.g. SDX65 clock
> driver not enabled by default but its pin controller enabled. This
> should be a consistent choice - we want by default all critical drivers
> enabled.
> 
> [...]

Applied, thanks!

[1/4] clk: qcom: Enable MSM8917 GCC by default
      commit: 8078fbed703c87c0144b79464001fd506609fdf9
[2/4] clk: qcom: Consistently enable MSM8939, MDM9615, SAR2130P and SDX65
      commit: 2ae7c380e9a1df87825da42bd141c963794734d0
[3/4] clk: qcom: Drop redundant ARM and ARM64 dependency on IPQ_GCC_5018
      commit: 6191dca2e1ac6949daffeaf2a47340f87e2b243a
[4/4] clk: qcom: Consistently handle MSM8996 and SAR2130P
      commit: efbc532e451e5c7aa8427d83461883dd88b9e1ba

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
