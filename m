Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392432;
	b=Mco5H5ZHPz7ZyDBVzeGI8hjCE7ZRcd5YKYnGa+7oPJD17vqqeuIhnBLScwEoM4s4cOqr
	 4SV1TD4lb+4zA8oKH/MHn2xFIo8lwWhTSJ0eCF+B482qAdt83YGcN+1ViMv1/nBA03C/j
	 0xTbSQiZOSsRXC8Gj1IfKJRhAWm5y9eJXAOi1KR3Q2Q9LERXrEdomHIwr8SNKavyzxFlU
	 3bpYBGKWb69JGUYML8xou6VjhekMrAtncGl1EpRSLyOCiq7PkymWBM40k7J2ZcOZrpfe6
	 YSepcK882N1ivXvHUdm+sBUTstDQPJKEMqbE3xek/fpkdcxs0cVTFXy73tV3AizVLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392432;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mGlJu4VYXN8oKZEv97NewrOvTBBstZBLZZftJPtBnxY=;
	b=Rl3CdVJE8oYi5QYyQusrVWBVeXNtq+OWf7iZKaMFx+0y8ZXxzBzl0TllxeZmTKVCK0IG
	 pAVN8HbhNSU5MKtSeC3g7uGXDUdd9iFjhHMue27RefmEP1VSSTOzY3u6wq3+khd5OHZEe
	 42YtyFAeojpm4xjAiixWq51VJpuQ8jUNR1BPw50Vc1SML998VmSseFOSFFPzdSNEbKIHO
	 JU5sM4CI3BzDXZEWPBVNJGFiQJxxZh63uJ/XXq6LJb9AB5ki/uz8K7AM58X9KXIPp9lmd
	 Qs2wSCHUIG8X3ctG5RC/4/BlhZQgmVpA2zae5US6fMRIhy+tC4Xz1tzKbOq89gDlLyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=abfGK9Qw;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6594B606A32D;
	Fri,  4 Dec 2026 13:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6594B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=abfGK9Qw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=mGlJu4VYXN8oKZEv97NewrOvTBBstZBLZZftJPtBnxY=; b=abfGK9QwJySozyCZ+gPtTDJUyx
	jVZH+1WkrnNslFGUqZiK2jjjxtkBRUet7dHqWpbXeHGtHuR5o9xpSRI/XWKef1vkev9MoUJ2ydqGx
	8/mTON1fINGy/3SKfuUGzTthol4OzqeHONo2ODDuO4ubK4hFNQ0bhFwcvDcAkkE48brmSZrdaIVg+
	m6uVrMKvaeq0wBYpjK6Po7pLeLAy44yaQojgMRur/5UnlHhb7y1kRQH0mDDytk0sToXLzcv67RQ5C
	hzYhIdnNKFg7YYetaveCkZjDp9p3yDCZcKi7oejDjELoK5JBKf7IMiSUByLMU2r1iMrUizODlJPkb
	vZCsb0pQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Elaine Zhang <zhangqing@rock-chips.com>,
	Cunhao Lu <1579567540@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v7 0/5] clk: rockchip: Add RK3572 clock and reset support
Date: Fri,  4 Dec 2026 14:53:23 +0100
Message-ID: <179639229711.1423707.2150369194659059917.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123-add-board-ok3572-c-clk-v7-0-16f6860191a9@qq.com>
References: <20261123-add-board-ok3572-c-clk-v7-0-16f6860191a9@qq.com>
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


On Mon, 23 Nov 2026 17:58:59 +0800, Cunhao Lu wrote:
> This is one of the subsystem submissions for RK3572 support.
> 
> This series adds the CRU binding, clock and reset IDs, an internal
> Rockchip 24-bit fractional divider helper, a composite clock macro with
> mux-table support, and the RK3572 clock and reset driver. The shared
> helpers precede the driver that uses them.
> 
> [...]

Applied, thanks!

[1/5] dt-bindings: clock: rockchip: Add RK3572 CRU
      commit: b01a6ccb223592aca34f202fe5b93b96689b5635
[2/5] clk: rockchip: Add 24-bit fractional divider support
      commit: 4ab989b18af92181cf0384cb909f4ea632d4e2e2
[3/5] clk: rockchip: Add composite clock macro with mux table
      commit: 38e34b7d7a898d0e1e5304388e18235dc15321b3
[5/5] clk: rockchip: Add RK3572 clock and reset support
      commit: bedc70d021f709a3eb76188656259cbb5aaef17b

I've dropped patch4 (clk: rockchip: Return errors from
rockchip_clk_of_add_provider(). If the provider addition fails during
init of the system-clock controller, we have so massive problems
that the system won't really run at all anyway.


Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
