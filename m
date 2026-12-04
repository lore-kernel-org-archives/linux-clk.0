Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420437;
	b=wvdkZnu6Z4nXlbSWGpzd59NIha3D7XfGephJGrAmaDYFdfT+1+qCGeqgifk2wVMGFCMJ
	 afRVzvVmaSexxyU/AkpvP4h3aR53G6RrjuNXHygV+eqtDagfzv4Fk4l/WxNi9kAIACOK7
	 F16Y3xLL317zCMj4AGunY4NG3eGSVLhA/a9mVKkJR5B6eq8BEP82RcIZ4qeCwgU8rGPyd
	 Bp5lk9ALXiZLkFw7Pn5qAPBE/tTUzn9GlJ0fM2uRtr1MDJns0DUBLypM0PshLj3FryGuU
	 bNnaXwsGE3SQ0Hanv017VosAkIOAJChHwNzCK1WnvesrIjXNzS9UrZ7TPtiUvKvGgbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v9Dtto/3AxjJ/RCXe1UMdou6bLThPtMU5xtVE5rMVb8=;
	b=QDx5WCoau6piw4LaLLaR1Ity4NO1tCRiy78S8Aa9ch4xH/GJgNCHS3XdYY8CHbZH00l5
	 gP1Fg+jLtu0sKfPJu4i/nwkdIy9jKG3hMUkA1ADm59c81KWeRBFJp+QEABdC7LNz7AVc9
	 kA3ejuVYXd253IqIOUhaYwr26OGrSFBtyCDkTUjqguYBHz3OFKGDipvKXyMh1eF4paqa8
	 qSQbrj8fBwnsr1634nIZlZMcZtH3y+VRMY+6sJAiXX3Ciyz4bOg61lrF7I9tofyN5CdhR
	 PlvSSAGnJIjBkLg0kTPgrLw2PvUacnXHlfHJY8n4nMkEjimeM1sW0PoxZmNk65bRZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7Kz+AAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D608F606A6B2;
	Fri,  4 Dec 2026 21:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7Kz+AAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1CD1F00A13;
	Fri,  4 Dec 2026 21:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420437;
	bh=v9Dtto/3AxjJ/RCXe1UMdou6bLThPtMU5xtVE5rMVb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O7Kz+AAv5UvPuhSx04MogSjwbodMSKqqMNkCtjYWqZuMxvVpxz1nDqXi5jtAndvRG
	 3g5aXC6JnYK07lZi3F35bYbqSEkwYGrxh9kl7m8tfw7L8+1sru5foPySpIVgPIbfMP
	 7FoY8zF3n+9Z7hSQQVLHKmgJZ7tz5kCgDK+TicI1J8XdeQfc6BphxMOeGDo+Gn5azb
	 4G4nqbL0xEYvBQVIxKBjpfHUz2uiwDXWMZ6LGFZhj35cmOdTjxsVGZFh6RyZ/jiql9
	 07vIUWiBrEgj8crqbJ/tLgy+hvxC9lKluDfD/WHis+zY5s63GUlOq8v3gYdbz9g2tJ
	 /g7KHobvP2sqg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Vladimir Zapolskiy <vz@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/4] clk: qcom: Add SM8350 camera clock controller
Date: Fri,  4 Dec 2026 15:39:58 -0600
Message-ID: <179642032019.1328189.3608362323980070606.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107173621.3538964-1-vz@kernel.org>
References: <20261107173621.3538964-1-vz@kernel.org>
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


On Sat, 07 Nov 2026 19:36:17 +0200, Vladimir Zapolskiy wrote:
> Add the camera clock controller (CAMCC) for Qualcomm SM8350 SoC, the
> clock configuration was taken from camcc-lahaina.c from msm-5.10.
> 
> CAM_CC_PLL0 runs at 1200MHz, which requires the SVS_L1 level of the MX
> rail, so it is set as the MX performance state in the device tree node.
> 
> Changes from v1 to v2:
> * removed linux/mod_devicetable.h explicit include per ask (Uwe),
> * PLL2 AUX2 input cannot be used in a meaningful way, removed it (Sashiko bot),
> * Lucid 5LPE PLLs should not fallback to Trion configuration (Sashiko bot).
> 
> [...]

Applied, thanks!

[1/4] dt-bindings: clock: qcom: Add SM8350 camera clock controller
      commit: eae7c36453de419228aac43a36daeaa11bae40c1
[2/4] clk: qcom: clk-alpha-pll: Add Lucid 5LPE PLL type
      commit: 28b9b6dc65f548c2f78759c0e8c5cd8555e0eb22
[3/4] clk: qcom: Add SM8350 camera clock controller driver
      commit: 989a5b91ab4726143b1ab70ec20cd971739279ce
[4/4] arm64: dts: qcom: sm8350: Add camera clock controller
      (no commit info)

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
