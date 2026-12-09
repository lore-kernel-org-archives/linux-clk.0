Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831280;
	b=23p5P1JBTHixUNSK7xOpeVDuo8iyUWZR/XU6zTXKKbBN6eYu9t536nLN6FpYPPqOkSYe
	 WD2WzGzwLnqfekd6Czp7dRNN/7WLzn9wKRFjgD5yCjq4JGpKfoGxzqiL8w5BEX0j79Unw
	 ro5l4eUwd6f/RcTWNU2rkD7qb06AQKp7pa5jHcxVPFgwv1S1LNv6fb2QRsqlEheJs7K9R
	 swjyIKv3vyWMyF//tTyAPmBXoihqrx4Du92J2K41p/PKaunMf20VJKTfOda23gdclGckV
	 R8p9xIXoeia2eHJkvMftfD71EBfvMH5t27Tm/Xc9cs3OdfTJxylBP3ijIBP2689J/tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gO8+RLZCWelzTRQ+tAbYn3fykHCjdF35l1xCudo2pDw=;
	b=hPj4NpFikymr/Z3a9rAPiF9zDaeHG0r2pIUkC7Ba/AS/lYeSY66t1C7nje6P2hm/yN4R
	 MLaSIFbHFpxxrETGC3BKVHUUuoLCgwaJSkE8T3YZN9UNby5hqX2ZbOWGWIvN1Dd4NkQSr
	 SJJL8wlrt+xw2HGJhUfCPtx5qArR4im0anl+mGoA2E3uE27b0obM23DBl+88s9exs7w2C
	 r6V8FxXK8saTGzpRBH5GJfDjJYViSiSUWXHMAQSUkpj2kKWYomhs+2J49Q8tbTFjPm03F
	 QutJsWyX/xDF+MzgrehzKuyaPR+QGV1AjWNB5ccrL62kwiJ16itQOdmitP0xvs6u14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oRyJzko0;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9385606A32F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 15:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9385606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oRyJzko0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so605807f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 07:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796831278; x=1797436078; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gO8+RLZCWelzTRQ+tAbYn3fykHCjdF35l1xCudo2pDw=;
        b=oRyJzko0nuMvTHNTOOADimWa6AvS8zhc+kvKEX0zGri/hNzwgZoKH9vwdl+Svl7Fnx
         vk2Wn64dqI9iekv1ZnxjWERC6ZZEIoEhhtvtk94XSWUQxvc3bkFJFDll/j2YtrmXgCi0
         sSTrprvNYmTkozVmf6LvLvmCSHEVlG5yYmHcRKfsNml1YZlFN10pYDOpHiMreANd8ezy
         wCN4ieaLQBXhEMITK+38uSCquXntBiFvdhb0QhWbTIVDjkZC1Ia2HrMVRirKqqQG0jjc
         7TJlAqof/N5i2Q9s9YoJOCWY8X82b0g1oPoiEpCTSFtiDv4cPORtKhxbdCiuWqenswyg
         pyGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831278; x=1797436078;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gO8+RLZCWelzTRQ+tAbYn3fykHCjdF35l1xCudo2pDw=;
        b=kL1mEllTd62QcNGSrPQEmGEEIC1r7rXq+ZJeGkxRGgvO8L8HhqqJwEBqsrCNgMO1oS
         tSgcupAucuXBCUkkiSPWzYb3baAaY9u5y3EhoYfXmpB8x9IaMLQCPlaZAEl65YxmZIap
         v+rwLXAeH+Gg7QzdnWZhU/ehlYmR/DwXZtbQsehrZ6UwG07NTY0iAiNMPUY3HG0yRAmN
         3VW/jAAiQWa7w+HPjhsjIBw/d+cA8BN18J8UvDzUEHqna8yUG+1L8M5Eh/0q69NYShBH
         er+aOXg41taiEkCbRlxrE2Jsy7O2VYN9KxwJxHyTwnFHtEWNeK0D3tjKBYJV13N+7eov
         qY0A==
X-Forwarded-Encrypted: i=1; AL+hErHoODu0VuN5HNLlWaSMvsAzDLLGEyMkmlr1Nzev/nz7HPp6F2Mdwyn4kpJIZ9MonRAZEOY23ZOfLz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIcO6rLhe1jybUOqAhKEpIjvB7FGF4VQ071ldeW22TfA84qEN0
	/Mhr+vZCu5AqAJrELG42dGAl9Xy1e6DYx/DiK+ZHc6jyiA2rIZC6QE+gNDwcIBwwQdI=
X-Gm-Gg: AZFdTZc1lXb54sToBeArI6YgXPJKrHM9zAP5MHH27qHmoGLpHI84w430bYHOa1XysAg
	/NHKcKfdFtTaOP17NI46ecNsARWFcCxIpdOYraCGqfwDtTdWVulfxYUNb4CiLNiByt5Qj9s9V0o
	1qPc3ifq+GP1R3238u3B9ykbzsNGDoezEb7iIg3/qzCdH1Y9fOTLBjPJsB9nNEGsvHGADwrzz/4
	k3iu2XwodwyIssjXph9lFF/EcpfQNMIO/r2jH5GldEkQlWsVAKc0Mxnvm5AeFu/zwHIywJEowVi
	sCCsV0+pGxukA3rd4896v+P0ODtLoaVUt9PMfmtANFDUcWuTKzb6EG5LcejNLMXTLgd4Xlbpg7K
	DJwHYvHqsELGP+goDTtjP/oidFw2++NtDTa5uYAb4v+1T3BcvYJCwa4ZoCIukiG19Sn4hL5Ok1O
	oDrt+K0a0jXmC6Fm0shGoV8lgCOw+RNiP22IxboX/Un/jay1XnnrX3BDiHnYO5EqgN9iCLlZVGR
	BrDffK2T2DxW24FJEOdy4cxLhG4lxtGEqorMZ7Ds7hY0zkPBKbrVdscC/761+tLjCpSoBY8xSEb
	onA5iEDsdMoR0OEBJ0sZKo3POLVgfI8A04G1rubhTeHIJ4YB
X-Received: by 2002:a05:6000:2b89:b0:490:2033:1477 with SMTP id ffacd0b85a97d-4e049d9f346mr3948437f8f.56.1796831278140;
        Wed, 09 Dec 2026 07:47:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm6876692f8f.47.2026.12.09.07.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:47:57 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 0/2] Add System-1 CRG for JHB100 SoC
From: Jerome Brunet <jbrunet@baylibre.com>
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Brian Masney <bmasney@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
References: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
Date: Wed, 09 Dec 2026 16:47:54 +0100
Message-Id: <179683127420.3916230.14933553013049223961.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2044; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=CbnEdbjuNrFQFUDFm7JBCwYsqFC2FH6fpKPKF4UYrww=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmSFdp7ebzdPN7NY2fKbXCZ1zGlorHCos2iME/OduJu0
 8VMM006SlkYxLgYZMUUWWq4q8XfSWp9mTVd5zbMHFYmkCEMXJwCMJGHVowM94Rmdy3sn80+S1KA
 94h0V9g+dds3bs/vXrYKulyWZCWVxcjwfH/3Ga8DX2Of7G3kNrJ45jF/m/+NxYq6TYrh1v87O+w
 4AA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The JHB100 SoC includes CRG (Clock and Reset Generator) for multiple
> subsystems:
> 
> The JHB100 SoC is divided into multiple subsystems, and basically
> each subsystem includes a CRG(Clock and Reset Generator):
>  - sys0crg/sys1crg/sys2crg/
>  - per0crg/per1crg/per2crg/per3crg/
>  - voutcrg
>  - vcecrg
>  - gpu0crg/gpu1crg
>  - cpucrg
>  - usbcrg
>  - host0crg/host1crg
>  - pcierpcrg
>  - husb0crg/husb1crg
>  - husbcmncrg
>  - husbd0crg/husbd1crg
>  - npucrg
> 
> [1]: https://lore.kernel.org/all/20261008123338.11081-1-changhuang.liang@starfivetech.com/
> 
> This is a split of the previously sent large series [1].

Ideally, keep the version numbering going next time. It is a lot easier to follow

> The original series had too many patches, and there was a lot of
> similar logic among the patches. To reduce the burden of repeating
> similar comments and reviews, the original series of patches was
> split up and a new series was established.
> 
> This series is based on the clk-next branch.
> 
> Changes since previous submission:
> - Change RESET_STARFIVE_JHB100 from select to imply.
> - Describe each clock parent with a struct jh71x0_parent_data. The clock
>   table is now made of struct jh71x0_crg_clk_data entries, filled with
>   JH71X0_EXT_PARENT() and JH71X0_INT_PARENT().
> - Drop the ext_clk/num_ext_clk members of struct jh71x0_crg_domain_info.
> - Drop the CLK_IS_CRITICAL and CLK_IGNORE_UNUSED flags.
> - Index the reset map by reset ID and drop .discontiguous.
> 
> Changhuang Liang (2):
>   clk: starfive: Add JHB100 System-1 clock generator driver
>   reset: starfive: jhb100: Add System-1 reset controller support

Nitpick: reset should come first since the clock driver instanciate it.

Does the reset part depends things we merged through clk in this cycle ?
- If no, I can apply the reset change now, and leave the reset to Philipp
- If yes, then the reset will have to go through clk too and
  I'll wait for Philipp's Ack on this change.

-- 
Jerome

