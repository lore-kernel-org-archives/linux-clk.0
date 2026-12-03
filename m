Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311871;
	b=vdbTc88hpnFk0p1zipFChqnYpe8fBVmZqQqowffEGeY5kWYw7NThzPXXSYgE56+u7TNq
	 q3fhQbPqJvniuqzq03l0OvZzHKWogVXq5Qxfw5RyqpUX5XkGhsHMlj0RBmh2NRts0/gls
	 MI81MFeBRaS0K0xgHG/DCi6rRtNm/3KZG3FKNIjMX8iuXxRyewciABobn9CQKKTtRKFWS
	 7y0etbULwkrGxfFbHlNp1/3DjvHbGbcuWIJaWZ8oUEGVOEzLMTh8iQ7fqVNgcGsOZvQpa
	 A03fRMfyvKNpUHqPm2pSoTw24wnQeHfcnikfmxj8aa2VkHAwU3TPZpqEaTcnYEaCUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
	b=wXgtUutTC/b/Fv23mk0rifC7rdzfS0e79wngXXYKpsV3O95R9Ry3squgW4G9VbzS5fR1
	 qdXXCGAnUF9DKRugKmjXUehb0KuhhiUaQNeH9nH1YiFGoyMccHhV9tKoJaoD5Jp6ICUM4
	 gz+k7foD/NKuNObH5FW0HV/M+RYjvU1SfUk4sZ4wJErRDOmMhMt9L8lTRYPzn76yf6q7r
	 wtHGBt8gkRXRhvbeEPK/S91nSN+1dyKnJggaZe/JswRr5T9CK2WQOjE32GCfxVo3pCXt7
	 HgzbLxchfqxXgVySVaOPZJct7p/9Kh3IiKP0q1D0sTij6wCRT5st6JzNU7+hjZjQkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P002e9+s;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A897606A32D
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A897606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P002e9+s
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so129187295e9.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311869; x=1796916669; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=P002e9+seK3kKdXpY/d35W6oXYu96F31zz3HnKwhfXgEW/AbNkj4S1pkRr9UydjTct
         F/bEgn5rdP8EKut6DDm4QSr8bys2Bnn/a/t3Uu0Ll3j5C1FE+9yQuN83dx1IxptQkeCq
         KVp+WNSP15c08y7k6QaGcMPldSfB0yUorXG0aE3uwhEkrO1DfNOO/o5uaMWEX+TxUQ3k
         9cUZasvrLG8qsb5ypSI7O1/AgQOf+ZP8sPUA9UIyX3B7l/jiu1kYN43Wa0VjUoNOGJKT
         9iHWbJARWTEYKFNJnoElAEJr8Wdo+wCXPGy+ZDK1PysSoMGvYY32AWKhnWiCLtWeByL4
         A3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311869; x=1796916669;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=eomA5rnQAq/XAZzNaxri7glWyvfB953CM4IxUin6CskJFcdgs6Zjr74YZ91aYZdrab
         9vZw2U0xGqNkEvCU7Bx8a6WefdSjN4yEaSdxso53qeVmSg1NCu2lmE3Z6sKCtcE19htX
         ixH57CVQzGVJp7WzvCEkL/cj/jgdBk4YuUenmaG9NDHdTdHg7RxJt21T3wKfmjR0BuGO
         iUHlsZS7X8ZHEADLfbcwZfzCUFneJYl3dDKLyDBhQSx8Dfjf/zhNYi7N0zrwHDnH3ipz
         SuNcNEzxgzIKg8WoKUYey8DqVHaPgFtwYKeDb6KKqhpX0sJH95a85R+Bu4EpG0tMS2KQ
         MRBg==
X-Forwarded-Encrypted: i=1; AL+hErHBOwJHEzGODlxzKuqgvFPNfN0jEkMNemPvqY3+CVBWAxEZ9u2vfTzNUBvBXXCZVEywNFWZrkwcQj4=@vger.kernel.org
X-Gm-Message-State: APuU4Z98REckTNUvqrPy+lrUvkGySdispHwpYR4BaKMeEzNyEY3QoEER
	EHqdldPeG9CfqwuK10+r2VIkCT4GFcrylThoDm145vzB+2Rv5xGlK7OfiAHXpNFO2Ak=
X-Gm-Gg: AZFdTZd9qBr9fawGN3q9IRDDZYH+VMkkLZrEb5Y/HkRnOL1IpyK4igy30XzNIXVkPrQ
	F96bwo+f9cw2TNoyQRn71nROJ4QuZ95Wfw2Ew+4qyCegKtkNd/szHlyXOE4glqAhNitrnmNCbjz
	008knx7U9+p4r/5XxvYrRgj8jLdcyfWoOg8PE/Y+ZVu1UT2A6t+hiaALBWzvbNFiUHqW+SGHbss
	R9hjLS4NxIlu8Bc7RGflhFeFdr3K0We5FLeQzJMdQ5dN3g7qxQPMhHhaVs4iyAWAEElhWnjdUDk
	dduDMwJfTxdTne6DDNGaJVGiEd6lOLtRQwTzGnLRDi5WgiMyaBwiAJAdwWTzHwXGq9KrgJt3hfq
	UjKiTMn0KH9Zgy+/4zqOk67TZ7B0Kb9khSIo2/0VSw5qJ0aREy0K4fRsGLxhc5qXUAWvL++l1TL
	62vWohl/vcKbpx0Vv6TrMvnCJFb4U7ABZ7G8MHWr/EKR7ubQYojkrqYXY6giGtzZpll/Y8g9A4+
	c8oXcn2eIgiwo4QZRFtZvEgzaL+9UtoiqoajZPCm7/spKQaZdhMiSzvM/ZITH7GB5JCvCbLl2AC
	gcPYN2LStnurmOr75jZvSPFLgUljPE5h/ev3k6jNdp0Ooo5mDcFLSUrubUZKeJuNXxmMMg==
X-Received: by 2002:a05:600c:4689:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbd8f021b1mr96518265e9.26.1796311868581;
        Thu, 03 Dec 2026 07:31:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm91009205e9.14.2026.12.03.07.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:07 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186462.3767986.11395022103142864090.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1281; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4pQBtQyrL4Ien+n4DVVIisDdPXpMKyLpo8BuATMSa0U=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZ9VqZGxWVafj16G2/OOdUZMqVUr2JLrHCPhm7qh
 j06G490lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCJKbxn+yn7kmytZ2/Cw25lJ
 sLC4vHL7h0sbdu5d8IBl4+JHt1v2yDP8r814ceKz2iQtq+qeA7IsqQdW7d4VcKnhUqhu5q/1P/d
 z8QMA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> When a divider register reads zero, divider_recalc_rate() currently
> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
> the parent rate.
> 
> This behaviour assumes a zero divisor acts as a pass-through, which
> does not apply to all hardware. Some dividers, for example PLL
> pre-dividers on Amlogic SoCs, come out of reset with a zero value
> that does not produce a usable clock. Returning the parent rate
> hides this fault behind an incorrect, plausible value.
> 
> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
> reporting the parent rate, so it cannot represent this hardware
> behaviour.
> 
> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
> is invalid. When this flag is set, recalc_rate() returns 0, making
> the faulty state visible to the clock framework rather than hiding it
> as a pass-through.
> 
> Return -EINVAL when the decoded divisor is zero in
> divider_ro_determine_rate, rather than dividing by zero or reporting
> a rate which does not exist.
>

Suggested-by: Jerome Brunet <jbrunet@baylibre.com>
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

Brian, could you let us know what you think about this ?

-- 
Jerome

