Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531301;
	b=1K78Zauiji8T9sWO40J9fV8Jtf18a+mat7xiIeW+e4JZl9+hSsjut+fj8yeQHCya8kUl
	 /bXg0n0PGz/n/LpTeYmQGDkgP0MtvxWmZijQWHdpy1B3U2YA4Bza4AoOKUAUeItwVz7/6
	 pu7CfJQj0o5pJTRb2yF64vbovNwRKU91BCU0fGl8rdv98Lh6DS+r5XyjB0bbJlwBM/mUJ
	 UNsLfcgLt6Zrp+iSddy4OYor15zIzg5iJLMbLjM9KJ17PY2zN+aYMEBP5mT6lr1wduzaQ
	 RTQPuazRFviXGNvf3sHo5PLJeZp8AIeLwBRyAntQH9SUqMhPfW+iar1zZiXOWTwObvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
	b=wq+8tm1LntIdUM4TTsoxC2MEu0yz+vONGieBeIf8KoP2tYndCX2R2Zax35QMbeWvxfyV
	 XSeKVQ5/YY4ssDAYTnzta991xKwGFIWj6PVgIsOkwsctre/5RPSR5oup/lUWEA/Ke4MRO
	 1tTYUpa7a85YkchgOnhVJbP3LgXfElVWWzHJPmk9Jdc70cRN9jfh9EmFU1idAmIiHgKUc
	 jCP9i/i7x8qTIPJh7qrnQaki4JCixvmtl27drPSxV8XEEx5z1UDBZr9EvzwovQGkbM8SX
	 OpUXH285toioWGrNskbZTJ8uJeXyV9mqAM0o0fdjYFSajPr2qiSOkAnSwyYu9CVsTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gr008q0w;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85DB606A6B9
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85DB606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gr008q0w
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-725f91c3357so1043732eaf.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 10:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531300; x=1798136100; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
        b=Gr008q0wHju7J7+CjLFxAZz2Qg7yFMPwvT8j9C4vJrCegzwX5G9cpOZTNNA/fF6hiI
         ikKGyP4QRB3ay+0Ee2/J8wHi1JXMmmst/kaADU1o9VA/rZdrymdeZi/LABYu/rl9y9OG
         93YHKKF54jjLqS9zMlwCchZSQC7G4Jhq17LWHILcUjLDkeZJ8wRgnOucYFdZ26bUeogq
         o0xHA1dXC80Oy9U1PtHh1ZXvqzXVVh6z7lri9wGalzIu7JhmDGxxHY4V+c3QvwZRpYUi
         BbIfyftT9WhHkQafWdF8NSGQG0eQjYVZ0dBfy+vQT4Mn5BOQ1lDZTs3DBzYwoFvb1ken
         PtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531300; x=1798136100;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
        b=WNEMvjpCyEfR1LaaSKAJLxL+/sSDuZJwa212Ly1aaSp8zc2Pv85nPgMGa6bUEG8bJu
         PuG9yT7EdTsxMBzbpWNvRfmk23k6jrsGqaPZQVsH1IfyEGzb99o9DSA4j+FDA5DyuEP2
         xN1RfWzYoEIbu22+HS0CS3nwkgejPr2MnfrBV9QW780HS/tuazlmN5ieQI7xSt9TMm/Q
         6r23UntbN/6MZ/+tVtGcXld1DVtQasqcuQ79beEd7WhFW1kBQqIvEeaYUmL0LeNIzLTm
         iG6xZI8GRqp5I5ky3jyDcq5WoasiJbNYCXbCYayZm12vmgo4SXAUSFq1iTEtXRyoMPiS
         4skw==
X-Forwarded-Encrypted: i=1; AL+hErEKQpGEHq9UdUZthA/+P+jUCaCxnb3XNwhbFp80bO/Lp92Ryq4OowFD2izOiepAlyTlvIfKSL32wWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9nD+HAxsBzWMLGG6wYFTZecbkbHOPGYk8hhmgf6tggVnqN4W2
	bUjOEgnHyxH0vK76lPzAKIrF7mibNYH8A9Zs+zOlDnisFDC1qmAnoi16CDAfBDn71qbzg/i6n+3
	IrcVXgaxpG79XhA==
X-Received: from otnl4.prod.google.com ([2002:a9d:7a84:0:b0:864:acee:74b4])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:16ac:b0:71b:c1a8:d01e with SMTP id 006d021491bc7-725d7a843c8mr2097279eaf.48.1797531299518;
 Thu, 17 Dec 2026 10:14:59 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:54 GMT
In-Reply-To: <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com> <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
Message-ID: <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Cooper Huang <cooper_huang@aspeedtech.com>, Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Cooper, Ryan,

Following up briefly since we saw Cooper on the spi: aspeed thread:
could you confirm whether SCU0_CLK_SEL1[22:20] (0x280) selects
MPLL / ((div + 1) * 4) (divisors 4..32) for bclk-gate and
SCU1_CLK_STOP[10:8] gate SCU1_CLK_MACHCLK for MAC0/1/2 on AST2700?
We have a clean v3 rebased on clk-next ready whenever you'd like it
posted.

Thanks,
Mo
