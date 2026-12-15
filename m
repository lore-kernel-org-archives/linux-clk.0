Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378651;
	b=XHcrcpkF3SlWxHxwyl1efQhhYVEBIjn7ME1SSNwyB0f3D+LS+Rb0zcohCV6ASEpxTMVg
	 9JWHtX+1TKpbws9D8i3ju6ctPwoLdEKjaBpPst6F/DV6tGrSlU18QdCnYr/6tqnPBn954
	 ViIWrxcIyIJHsgAnWmLpHNL1DurbcNtc9/p9HDj92V5d/GL2wj8fHCdRBBVrQytjPYeDQ
	 s7+2iqxXZqPKhHKA+uuaZayfmJpHW/7IbIhlKBUNs+g0SVag+GnxL2Dsu5fjEde8E//8Z
	 4Ve4CP6qzsxEsfT0uKU7fpF6ayGLCHmjmdQX7Fg6o1hPfwpF6cgYPnTqcsNrUVP0pXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
	b=UA6nZ9mrA5rrI280f7IyHVjKnVgAUTsXAGcd74LcKuCFVsSIwS1DOm/v3sAVaRsGYKan
	 3Mk7GbpnyKVDoK6fLSb+4Pk/isDk0Z78MEw84697ZjEkn52JE5NTon/OmJixXE2dTnocP
	 vSxDq/rhAxeBbMFy7l46bhbC+k4rN1532auqxrkHIDHDeTw9/vwxp3FXfWGWlcE8qN5/c
	 kGeYrgN18q+jGgEFOa9gzkOpbRuNBDfJd4lh/QZcIKzmoYu3MU2kAcbwFn9pWLPM9Lrpp
	 2nNseOjfT3DSHLC74KNlkx37AgWLbGPtx/KnLeK0NkrZm4bfEI+YK3vHw3B+9w1+xHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P0dtpX2J;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF77E606A329
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF77E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P0dtpX2J
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a489564e1so965143eec.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378650; x=1797983450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=P0dtpX2JAdLk/rshtJ6k9FWSshj3PkLqoY/8tFpvaG0JFoGvW7/Y+CQAjLO40kdgzS
         srJYZnLBHCsLFQ0l08NCRX5bsOBxXJsbC8kVHS2Q9wIfiPTNh6Cl399Poy55EYzA7DpX
         VyaaWLXdDoWwqntjWqMUdwqrcwNnB5rHo3U6Fl+LbV3x996pb6KbPLGqPbLo8OeYO1QC
         TMdkwcmYai5RoV3VoO6ei1S7nzEm/lZRYa0ZfeiMHX2Zjy1scRXKz49Z/TcTliHyTWRP
         bR47oP1uyddTd9lZsU75PuHYsVweyPNW5qIlAVq/794zOUEg1Mi07smj5ZPyP+DCIw/v
         LJuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378650; x=1797983450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=0aMHpF5k10E1MW0xqi9plpiP534XOmLhDRwkmSFcKxYxTokRbPl9Ce3X9j4NfKEj1g
         xb63SEiPfntAPHudT0rZAUi/BNyfyr1biKj5CngN9L9xnVjPu9BilteIUnXRvcNOOIOp
         xxwPz/Rh9MTPTlgHExYO9ycPl5w5b8xsiRgYAfGwQw38mbzJoVLKzf7D22PfHeKL0+KO
         dyrO1yKoGtNq6gieAANywpn6S36I5xr8mUd9rFxqBeF85/Jo75hhcD+sujuDLJlYHCc9
         XIfznyAaXNiPSlYYyO30Jucks1FtOU2CB4GNPcKyVqBvFjV6w5z5npTuTA59LrSbPBKP
         kZ/w==
X-Forwarded-Encrypted: i=1; AL+hErFfgmWoct+Adru+ToZVYlZOH6XyDW6C3wOEDPkfwsIPFoYvnSASfJzGA0lKhXaeHrMik2h8C/k2joc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4nvu+3UlLbOKrdivyxGAa/5D8dBVB9zRKRtN8N7dHBd/EbPIG
	wr+gfudED5zfVVyY0YNJ1wCuxq/rYQ6XNzZHr9BNcYEyxzCnzqJE9P8dxeFv2w8sroW8Es6OQYI
	2AR9/Cag6qCBhOg==
X-Received: from dlbdm31.prod.google.com ([2002:a05:7022:6b9f:b0:1b7:761b:f89a])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd4:20b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b8ee5b7f8cmr329695c88.29.1797378649537;
 Tue, 15 Dec 2026 15:50:49 -0800 (PST)
Date: Tue, 15 Dec 2026 23:50:48 GMT
In-Reply-To: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com> <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
Message-ID: <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

Please disregard v1 and v2 of this patch; I am withdrawing it. Sorry
for the noise, and for sending v2 so quickly after v1.

Problems I found after sending:

- The changelog says PCIe and MAC drivers see a 0 Hz rate. I could not
  find an in-tree consumer that reads the rate of bclk-gate or the
  mac*clk gates, so that impact statement is not supported and the
  Fixes: tag is not justified as written.
- I have not verified the SCU0_CLK_SEL1[22:20] divider (parent and
  divider table) against the AST2700 datasheet.
- The devm action added in v2 unregisters the bclk divider while its
  non-devm child gate is still registered, so v2 is worse than v1 on
  the unwind path.

I will only resend if I can confirm the register description with
Aspeed and show a real consumer. Ryan, if you can confirm what
SCU0 0x280[22:20] selects on AST2700, that would help.

Thanks,
Mo
