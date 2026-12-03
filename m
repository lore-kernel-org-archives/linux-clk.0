Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322873;
	b=BFG07nOWLPSSJ6TP3UP7lllnDlKksIQLTYD82Z2pg9Yv8o3TOPH5L985ggGHk7i6w0Lb
	 N7zV8fTebtBMir6ZZSLrB05XijU+9aSJa5VObJKdC+mGfnvnSVDECcCawbYyv2YS1aRW5
	 v+kmZqquHg56ZZpbdQ2otYvM1DvqWiNEMNxcaCjb8eKlB80hzQ7ow7nMIri9zOSzfB5Z5
	 3hVXmjPZXFJV/YFpRLz7jwxoqkdc5DFLwkFhXZfa+TVcjGVLrwZjeYRTLR+p1nV3l5lKC
	 O60+UujooMeolslZGPuRmw4o7Qa7Njt9EPwWBSHCIenqmWZffxZ5AnV35BPaF9sTV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
	b=FygOPpYFRSMnjiBs0usG+295zRV95W7GM0Ls7Nc/zs+WpKqI0059Sui+aVYYpsppQgMs
	 KM2onaRsfB1Ezw//6Bx0KXYFZoKTtwW5LZWy/v1MTVzAexyurm1LMLv575aZnQWVQCh6b
	 QGd3YFzA1TS3f5oevIO9AsflPX827yiOhaougohI299/6b2yjoz6UQRuAQLmwoRiK5I5L
	 tEMwTvAGSxwf1UexxV5MFC7Q7FqnHvbUiyGvxo73Alagship+1Cirnv2CNhyxfw7bBA6Z
	 3Xzdac+8ZYeHl5EmuPuWXfKnybYb4c6HyG7jkwNV3M/jXtWlVC0LSDD+/aHDt7D4X8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmZwHQKD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BC7606A32D
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 18:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmZwHQKD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so511045e9.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 10:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322871; x=1796927671; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=YmZwHQKDEF5S5jG8Yq66sctF1XYtPgdRoFg5rldTQrYpC6OPXAddnIAAsvEkOs9K/L
         X+JBH6zS0jgdTGQ2LR7NCoV04CQbDuTTaP+asrhryq7bbESCerR+1+ZDRPpQO/4EyYBq
         CE46HDqFiF+IjJTdYIxxa5rgnv/81STPv8zHBs2cy9bzxNekk1fUQmDqVPtrnsFnGbvi
         5fChx4YIYtxRpZ8VKAQLnFoEj6BlRiL5I82vLS/CMAE9wGJpHbZ4JoJMUkCd8/snk/Uz
         dduL1JuyfSP5JtJglr4lawHj5KgIHBZI9b5PumFCzR122Na88BYm1I7s+aYLfggC1fV6
         02hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322871; x=1796927671;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=vTBzqSFEDh9vzF8eljjmxKBsAKusvsQH02+w8TFJ02sYogmFTMSAcIk9ZdsYQdIYU4
         VhvUJ7K7otrKNZDT8nuCq++AQUcTEU0xpIEogDO0vIxRFlLTi2dg/65uLc4FDgb3ekR9
         wDI92DUb3luJX17YqlnhNaAqsMUq7NpmQcV6Fu3TKZuc65hFrFJgGPw8XDvdc61nYQ0U
         WtHRb28O2it4YvfxwwVsfhD3eTmzva379N/e1ZvS2ZOsFcdD+30Y4jy8a8yQRpRoI830
         IA/YzG4jWuuf6XkX+E8ViG94qOgn7zh8stBpgAfm0dIJlJgzEEGaeBQetSl3VIyBs79h
         ANCw==
X-Forwarded-Encrypted: i=1; AL+hErEPzaP7RBlCjcPM9OZJYP9CBH529PV7pD/wqKQuBRJlwOupb9G15XuHDexZVHLCTiS2zhepOL6tyrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/miuIgCISlQBI6NBMrAR52odIgLkLn5yb1Yozmqc+KX0M0hB4R
	6WSkJgG2DaMz62ebw8tQ8iLnl8YFGUcOiHeooKHdiz3f7Y/Q9euES0WmGlbi4CtCbEU=
X-Gm-Gg: AZFdTZcaDQblfv5+489X+CUZt6CCqlyK+YwINEKgVLMa9L/7BA7QTSIwBhqOf1ZLPXQ
	igbRRiFjtkHAsTbB4KtnF9I3Q4y7b0IwnGbH1Cnsqw0rAMvMWRJ4HZw7a5748sKIU+wEf4PuYxD
	TahqN8hBUDO2gO4Z/5l3RMugKu4kekiJWjCsCgKZylybhS8D9TU17v7ILqHgRpx/1KZFSXDxGSi
	CDQoJqqMtwtkp2Jh3Re2dCoZRLx6KjRq+lEf2ZNR80lXfAganRJ6X9cH4QNBP2nF3sUUhtjbwej
	MMBgFc1nJQNu0/I4X46jdZO+iDYd9XNGx/3nW29jShtbOkanFtZ056joEZ7yhI2yYPJwqZIZIGS
	hILCTaJGHJW8KjsUamANKcMGvWzrwg4w7AGNOh0kJEVxih0sfazNUEeG80KXIO3slU0C2Z3J7Oj
	49w0S0IfhfCWHjiMdRwk0CadXjStmi+P/1dpwg6T+hTAg+pr6mcqT8Bdj5U29+8jiIkY+IYQUv9
	BOk88JpbCqJD4Tb+Kz4kNN7mld6XiPKUIPao1haAG1Wwc3Ue+mVUlXLmhUxhf1mATwwTtnyns4B
	s0+3482s7gMfwpUjW6t4+zeteDQ6DSukh1m8p3XYMVxDhCdz
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr103454145e9.22.1796322871383;
        Thu, 03 Dec 2026 10:34:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm676999f8f.26.2026.12.03.10.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:34:30 -0800 (PST)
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
Subject: Re: [PATCH v2 0/2] clk: sophgo: sg2042: Keep gates used by
 firmware enabled
From: Jerome Brunet <jbrunet@baylibre.com>
To: Yao Zi <me@ziyao.cc>
Cc: Icenowy Zheng <uwu@icenowy.me>, Rob Herring <robh@kernel.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axGvtPcYNBXVHOtK@pie>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
 <axGvtPcYNBXVHOtK@pie>
Date: Thu, 03 Dec 2026 19:34:29 +0100
Message-Id: <179632286978.3916230.15353016991874586858.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3947; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4PqDGtDyz51Q52Em1hmSQGOoHnT77iE21pD/L00Pbbo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC20zz4iaz/+tcaOvSFR3fedtKe2tpk1Vs9Izkqdz7f
 j8SND/RUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIk8mcrwP7jg/dWbCZeiHbV/
 u/ct31bX/OYop2T22Z9vmPx8cwy+MzEyXBfUt4zczXaQJXaBtvzOR0VHKj1/Z9dOdHP/v4qnP+0
 yMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 18:06 +0000, Yao Zi wrote:
> On Thu, Dec 03, 2026 at 12:29:33AM +0800, Icenowy Zheng wrote:
> > 在 2026-12-02三的 08:50 -0600，Rob Herring写道：
> > > On Fri, Nov 27, 2026 at 04:01:32PM +0100, Jerome Brunet wrote:
> > > > > On Milk-V Pioneer, firmware uses I2C0 for the EFI RTC and the serial
> > > > > flash for its own image and EFI variables. Both sit behind clock gates
> > > > > shared with devices Linux drives, so runtime PM on the Linux side can
> > > > > turn them off under the firmware, and GetTime() returns EFI_NOT_READY.
> > > > > 
> > > > > Let firmware list such gates in protected-clocks on the clkgen node,
> > > > > and keep them enabled.
> > > > > 
> > > > > qcom, the only current user of protected-clocks, does not register such
> > > > > clocks at all. That would break the I2C controllers Linux uses, as the
> > > > > DesignWare driver needs the clock rate, so here they stay registered and
> > > > > are only kept on. I'm not sure this fits the intended use; suggestions
> > > > > welcome.
> > > > > 
> > > > > Tested on Milk-V Pioneer.
> > > > > 
> > > > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > > > ---
> > > > > Changes in v2:
> > > > > - Drop the EFI MMIO patch, Ard is taking it through the EFI tree
> > > > > - Use protected-clocks instead of scanning reserved nodes under /soc
> > > > >   (Krzysztof)
> > > > 
> > > > Hey Krzysztof,
> > > > 
> > > > Using protected-clocks in the way proposed in this series would give it a different
> > > > behavior/meaning compared to what introduced it in Qcom:
> > > > 
> > > > - Qualcomm skips registering listed clocks. A consumer requesting a listed ID gets NULL.
> > > > - SG2042 still registers listed gates and marks them CLK_IS_CRITICAL.
> > > >   A consumer gets a valid clock handle, can read its rate, but releasing its enable
> > > >   reference won’t turn off the hardware gate.
> > > > 
> > > > Having different meaning for the same property is not ideal, is it ?
> > > > Eventually that might be something we could fold into the framework, but that can only
> > > > happen if the meaning is consistent.
> > 
> > Well in fact the purpose isn't the same on QCOM and SG2042 here:
> > 
> > - On Qualcomm platforms, all resources specified as "protected" in DT is
> > really protected by the TEE. If Linux even dare to touch these resources,
> > the TEE will consider this as tamper of TEE security and hang the system,
> > so these resources should never be touched by Linux.
> > - On SG2042, there's no security enforcement on these resources, and Linux
> > has the permission to access them. However this will render some part of
> > the EFI runtime service unavailable, so for the sake of EFI runtime service
> > availability these resources need to be kept on by Linux.
> > 
> > These two behaviors are not possible to be unified, although the latter
> > isn't restricted to SG2042 and is common on EFI-booted embedded systems.
> > 
> > Maybe a new name (instead of protected-*) could be chosen for the latter
> > behavior. Considering it would behaves like the `assigned-clock*` family
> > when in the clock framework, maybe something like `assigned-clock-on = <0>
> > /* doing nothing */, <1> /* keep the corresponding assigned-clocks entry on
> > */;` ?
> 
> If we are introducing a property to protect clocks used by firmware,
> it should probably protect all its states from changing, e.g., rate.
> 
> The firmware might expect a specific rate for the clock, and if its rate
> is changed by requests to sibling clocks sharing the same parent, the
> firmware wouldn't be able to restore the expected state without racing
> with the kernel.
> 
> assigned-clock-rates/parents aren't a solution here, since they're only
> initial settings and not exclusive.

Maybe something on the same model as gpio-hog ? the use-case looks very similar.

-- 
Jerome

