Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392428;
	b=1sc1tP+l06lrmkNjrsLwh1+hAtzcxjqZvQJdAv0FShcB0QHL3ibaFOI4MuijogKTWTLw
	 2ocyw61LugVKYcYyBPCSeb3FkrIEMum6fXl3Ll5kdBI5Wa9qubcDpYBdFM/3/ecOHYw2e
	 kDILTvP3a/rUmh33NCRc9ZIbVQG1/CF5z1BXnN8mvfkZ1M37jiDL6WbI8OkkJas/fkiHM
	 yL3oncIdjxaSZs37+A81jr6CQEInobVR6eVhQ3VsIYFSf95+yiqQOB2WCrIhO/Cxn9TDB
	 v93JJH7OT0ldTQVEziKkjpVTWP+UNpIbNDbaVMz86EDUvfQeKMyWU+LDlLNGJ31fbMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392428;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WVc/bATpzcC3rAdDG5SXsSbrren8sRecfzU0YaE+5oA=;
	b=0ZAcIFArEtA8bXkxESFVp5v35i4cj0uiVFl1c6RiXSk+IiwyijUD+aBT0zt+tzEeN4ek
	 Lo5mb9gUjAh99V7+uCCc/b9Ejb9GOM3W314Su2UFJ3gx80AfoU0i6bXmv2xeys6xOJCN9
	 lBEBYl88TG9bzrI0wb1S49mUOC3fKiEvYQAfdLz8Tl7G1/Ix5EgeZAMAvdK0jNyKfll57
	 ohDPKKkE9BXM3pRJts8Nu364QolCjfb6fDkgMxVV2sPJna2oV4CHfsfQVj4NosIu7YJxp
	 YDjmCJ9IdXA645Uq0SoqjPOU5RetuUn1F+obgseMhzOuNMY33YrRPdiUEl4LKhbukgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="nK9lg/ul";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A8B606A322;
	Fri,  4 Dec 2026 13:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=nK9lg/ul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=WVc/bATpzcC3rAdDG5SXsSbrren8sRecfzU0YaE+5oA=; b=nK9lg/ullyN1TWtCvVWKGDa/so
	1ipwT1nNyNPIkmrydIfv3S/NylVYg/eaHnWoA7qSyU021uevM27pwp0tRxoq3d+qkmh3iInVeFjmk
	MMhj/KwtAKI2JxPkaqfJwQbKB33dPCpLrHTRQp5lPUoFXB09XjlkIEqE0S44d8r/aNe/HQT7sR88W
	btRpSeP83XKdtg3eC5jmjsujWjeKpg1Y8s+/MqzNYvxdn1cHV4trbMP2Nmj/g9f5ZG3qzA4Disjp0
	kipA8HfAtgF+E2clXz6TUHLARgWKoQ2VQLi9iCHinADCd5+bzkxYqJI205i8z1L+uYVW0+IlsJ8MM
	y1g0OFlA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Dustin Lundquist <dustin@null-ptr.net>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Jagan Teki <jagan@edgeble.ai>,
	Elaine Zhang <zhangqing@rock-chips.com>
Subject: Re: [PATCH] clk: rockchip: pass the mux mask, not its width, for table muxes
Date: Fri,  4 Dec 2026 14:53:24 +0100
Message-ID: <179639229708.1423707.10803507705453788086.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
References: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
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


On Mon, 30 Nov 2026 20:26:05 -0800, Dustin Lundquist wrote:
> rockchip_clk_register_branches() passes the mux width to
> clk_register_mux_table(), whose argument is a mask. A 2-bit table mux
> therefore gets mask 0b10, and because Rockchip muxes use HIWORD write
> enables, bit 0 of the field is never written.
> 
> The only MUXTBL user is RV1126's rgmii_mode_clk (CRU_GMAC_CON[3:2],
> table { 2, 3, 0, 1 }). Selecting the /5 parent for 100 Mbit/s RGMII
> writes 0b11, which lands as 0b10, the /50 parent. The clock framework
> reports 25 MHz while the MAC's TX clock runs at 2.5 MHz, so at
> 100 Mbit/s the link comes up and receives, but nothing sent arrives.
> 1000 Mbit/s (0b00) and 10 Mbit/s (0b10) are unaffected.
> 
> [...]

Applied, thanks!

[1/1] clk: rockchip: pass the mux mask, not its width, for table muxes
      commit: fd87367af7d8d13d7b2469d968ef77be5badb51d

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
