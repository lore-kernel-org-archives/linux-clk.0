Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688442;
	b=DN9L5ToMYmtfss+lyxPNeGwt/gwaRjYD97kvtGeUoM0Cad8v+upGHfb+k+nn4WVSsUjg
	 9sNtG2BtLMJUF0HA6N9GQD8SOML+QO85c22nd7wVTO+GAp+DT0NcJmDPPE3ivWP74dyZ6
	 qj1f0IcxijnviU+ccN8GAvuKPdi7XcmSHLEICxfWbB/eqYKGIFVOOPMAScKTp4T6+9czw
	 4xH1U4+xoUGIHiNJEQs/DYCrBeu5lidlwfDto4qnJl1qM7TwYB4rRbOo65lz8nptUHLbN
	 Fx1CBlvnI29mm1Ils8IIKrwYlcecyJrl1eiEyRmuI5nQCsihcC9M3gJz7KMkPiMi7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688442;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4KinvBmvOWtQXJYAKQD4EI9RBPxWHXRSTXDo5uO8nlw=;
	b=r7hnisjsCiy/LFyNUqjHmwtLINZzzJYzU1kGg/OMvPh9xannP7agWp2f9auQziMl3VJQ
	 aCJBY/SzNdmtVc33PQdan1gFupJRACWaoSvwmcI9D1GLDSz4/Pe5eMWZrw71HJa46vmhl
	 7yC+y4vJnHQrGmnLNsGPX9TWlr/2wCx86/cWFBibnm1/CMFI+fdrYvdK0QveoH58H6zMU
	 MZgBUbTviSE2+OwTiCTK4q4dRP8fPwwRlGCVLcsr9TUTuegd44hr2igllqW3Mj3WLXJBF
	 EgHRlgOgnGQXvScP3LHYUimG53I4NrSpNVHfhXvJbFxrvBz5cDdYQHmmuDjLO7lDH3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TDWZMCqW;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD2B606A31D;
	Tue,  8 Dec 2026 00:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TDWZMCqW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=4KinvBmvOWtQXJYAKQD4EI9RBPxWHXRSTXDo5uO8nlw=; b=TDWZMCqWQQR+VnbtKOIFS5XQHa
	q2jZ5iN9K/rxBu6SduE9C3eZG6g7PxqJWQmbuhiqJfhlT2UV0I/mx+AugOJ8o3O3tQ3sjgCopYBxe
	LGNtTuP4VTwCMIjTiQkl3eeYriPSL19SkffmQrppklhJpbWmhOqr/k8ZQTV2NBm2orpF+/bNeaB58
	0mza5GxcSKul7Q2N3PcD7O4FSIfzIEimZ2HPID59VJmtSpSOf+btY6mWzbgNnWdhmDqszFmg/4FBs
	xEs3S7hmBGhiXnotghCP6jWlAqdctA4jGPtYDyDo3//UP6lQVMflHVFpTVHYtpeyjrIxWcf9OfHLd
	vx8IlaNg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Tim Surber <me@timsurber.de>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Elaine Zhang <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent rate
Date: Tue,  8 Dec 2026 00:41:30 +0100
Message-ID: <179668688590.2247511.8412639278047481315.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207215723.847452-1-me@timsurber.de>
References: <20261207215723.847452-1-me@timsurber.de>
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


On Mon, 07 Dec 2026 22:57:17 +0100, Tim Surber wrote:
> All RK3588 audio fractional dividers except clk_i2s5_8ch_tx_frac and
> clk_i2s6_8ch_rx_frac are registered with CLK_SET_RATE_PARENT. Without
> it, the divider cannot raise the rate of its *_src parent again once the
> parent has been lowered, so e.g. 176.4 kHz playback on HDMI0 after a
> 192 kHz stream runs at about 54% speed.
> 
> Add CLK_SET_RATE_PARENT to both dividers, as on all other RK3588 I2S
> and SPDIF fractional dividers and in the vendor kernel.
> 
> [...]

Applied, thanks!

[1/1] clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent rate
      commit: 705d87c7001913324bc963f79f4168f16a26a4fb

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
