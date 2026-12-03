Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293606;
	b=wyCc8QFMYa2kNdZeng/0kZhMokY6xBCa2yWYliORlQSjNELpcp+A8ZiJjEqRgwmYERBt
	 X9GOVQVwr9vAyffIfMnUAH60vejg0PA2se9j5TjQ4gHbXCZsWfqg/P/JZE0vBH5Nckk9q
	 wQRy4vqnb2eJ8NKkCtXvc+W/FTyN4KKv/dgECpzTFWDEVo4Z1bTVn5BrnNmWWYGNZivMb
	 jnCIwuhJZaDNxpiBxW808HEWwovURUxw8EdbAIiAT2tg40fqIAcvKT+EGTN9Z53+4vsLz
	 XlSswgGnIo1mkaFz8M3hAIYaNKvteNEOtlCDH9SfIQKB8oJtiANTn3IN1Gqqg6e/ppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=k0uiYjRzUVkhVQqpSZ+18wjAmOCWyU13vS/R94ZG3g8=;
	b=S8BdQxPEyoSr3l7uBXuhx4bP4q8UO7ipz6uwUOfBycLBw0A+5euNk4Q2Zp8c1C+POYIO
	 qTejvTbs+24uE/JP6m9QU3acV8RPHU4G8AdzEM1/SzS+SgK+4Koyeqvb2i7jnQKW/vXJ5
	 GeEcVF8s5F8AfTsWv4QdVoL0XGBG+cRZvOKCK+XKHDcvEYNxwSyxOdm8JA54uAElilG0e
	 2YciIJnufC30VQ30do5vGATGkdi44ud5zy3UEy6GVuIlqTBdl3AOKSv1syiwEGln+1sES
	 Fgc2GoLTyKX5+dmBYdZxsUJHajo6xInCvd2zgGPGFbXs9w+coyS90vgY/EAEDmKnp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ChoNOuwB;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7663B606A32F
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 10:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7663B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ChoNOuwB
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so14646180a12.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796293604; x=1796898404; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k0uiYjRzUVkhVQqpSZ+18wjAmOCWyU13vS/R94ZG3g8=;
        b=ChoNOuwBR114ihaymPMDEmuA5RuDOB52OrFF/C/KgeCePkNCAr/AI9In/pw99dQNAh
         tYV2rlcm56hudQ0y1yy3EVQai4dIDAFR672MjY9QMvcTf0QpSIRNTcnblAsunBA6v3o2
         of6VlUtcXhlGR0iQxlsQijMKfnXsR6nwMyogGqigSH96LzEomwEiEh5pMVyAVpiJfHzv
         9yjx2yndNgigCj/rNJg+pl/w/I7adQsDAkCslkl4Lil4ltm0lz99g4d01bwL6xIqxiue
         EcLDmjgYpjNxRGj7GeN9bygnAOGSFFth/HJax9hE1KdxM64Z2P3XSwoNtWbgVAnu0hI7
         /0UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293604; x=1796898404;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k0uiYjRzUVkhVQqpSZ+18wjAmOCWyU13vS/R94ZG3g8=;
        b=0LE+0YQJ3Qgq1/tbnwbYoQ4kWF6TRC+0Iqb4M6DnBiwo16po1OLPv7q461qQ7b1Sou
         GwpFDkxbHqqTCh2nxY6jp9hiNqePgPg3h4g0mhN4+dx/WceeHiuNPtLTDT+l+TPv2rQV
         ra+9dO1wOXg79Vz7z4sKayeOpUmW0URTQwJa576hADsHPlpiaomnxE3Z6Ez9ses0aYds
         b8Qcvupby1zBTKLFr9o1mdq9ZUgFW8F6PVMUViLE82mg98obuwMScuXL5RuqVJ3ejfi+
         /cwTO6AXfPFgFbt/Wgcx7i6khHC9F3tQs8T/bcqw6YCwaYC3ov3DjN6DM6ZsqK2g1amS
         le/Q==
X-Forwarded-Encrypted: i=1; AL+hErG25eZujrijk+GFitPbrk60E1z11EdKZcaIDRohXjBWzt6vrnSzEfD6970vEmpdx3/1Xi3wr+Hew3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8/CDKYNpDxyF2m1Qv9ijOnj07hFrPopOgjDUFtMmf1YBxo7kO
	b8y8ozPV/cRWxFgwwaQ6m/yOAo+AsnYI8mVurqyCpU6XOT7kqrh3OgfkIZMRcTF8CP0=
X-Gm-Gg: AZFdTZchx9X0EOiGd7kDr7FldHRA+wBSk99Xu7/ziBwBMBaKpidNVGUAJNtOn5wHooP
	a/mVqGFqXlONP9exp6ZD52RWMjUFdGqKsQ3lzfxOyXGC8CRSig0TmLsj2YXDw7MhxbiS/JPHi7L
	nn1WUhDtTm9SuuVoQBPBjgvV/Mw/hfVIR/GM7hMqKjwKthybsn5KRCJ6V38g9LgZcmH30ZawSqC
	S5lG9Fkm4YTMjP+TJFGZo0ByhWnGpSISyKdUI0Lp9odcBBndKtOqH6u1TP8m5WmIM/Q6axXaVu5
	37QmzEu8KBJCL8LkbuhV+Ejy2TxjGzh3rvZp2geQ2REOqcUGg1P8/tvGFHmJvEpw+fCQnV3FQ13
	Q6/dpnwLKC/elLP15o0C7+ecYy9sR17EM7xx+q+pJbQ4nPgLqsUzEiQIni7LLXMIH8yHxoeCzGA
	fqNjXSWFT1HQY6Vm+vKVLbVefr8OkvAz1iPAxpIO1869KEIRUeCVJleCxDxoxK4+giEIi3O5XVo
	YuxFEF9dpZXl2rK4jpoyee3BtWHksXTf3Fb1XPcHU4R9lpjGoJbkodaA4pLqWQzr6cOfytjMTxg
	xVZxZ0qiIF0WolQCS24yF+kt3BsMkspcPh629mApsYKFLN0B
X-Received: by 2002:a05:6402:5486:b0:6bb:33c1:ccee with SMTP id 4fb4d7f45d1cf-6bb33c1cfbemr19252938a12.14.1796293603895;
        Thu, 03 Dec 2026 02:26:43 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba6f8fa5b9sm16008302a12.37.2026.12.03.02.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:26:43 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again
 after unregistering it
From: Jerome Brunet <jbrunet@baylibre.com>
To: Joshua Covington <joshuacov@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261124231751.83938-2-joshuacov@gmail.com>
References: <20261124231751.83938-1-joshuacov@gmail.com>
 <20261124231751.83938-2-joshuacov@gmail.com>
Date: Thu, 03 Dec 2026 11:26:39 +0100
Message-Id: <179629359981.3767986.8254684000680163977.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2477; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ivvwoIBh3BHqQYwq/WZbw4vhNp0RIIWrAJY1XG7Ul9M=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCzo8M42ZVZLZFOD6cGOlsulSWe+/+Hbye2y6VfHMyE
 fLjeWbaUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgImcXcvI0Py/WbxZaOHljZO3
 WB/r/Jawecrfx/+UUi6KzJJ6Ij3zmwnDP8t7ivOes8r1Wor5TPRjm64eKB+QN/lq6YtTLGfCi9+
 X8wMA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> __clk_register() sets hw->init to NULL, and clk_unregister() leaves
> hw->core and hw->clk pointing to the clk_core and clk it is about to
> release. A driver with statically allocated clk_hw structures can
> therefore not register them again, e.g. when its device is unbound and
> bound again. The second registration has no init data and oopses. A
> clk_parent_data.hw reference to such a clk_hw also resolves to the
> freed clk_core of the previous registration.
> 
> Keep the init pointer in the clk_core, and put it back into the clk_hw
> when the registration fails and when the clock is unregistered. Init
> data on the stack of the registering function is gone by the time the
> clock is unregistered, so leave hw->init NULL in that case. This has to
> be checked at registration, as object_is_on_stack() only looks at the
> stack of the current task. Also clear hw->core and hw->clk on
> unregistration, so that a reference to an unregistered clk_hw is
> treated as an orphan.
> 
> Fixes: 0214f33c4e0e ("clk: Overwrite clk_hw::init with NULL during clk_register()")
> Link: https://lore.kernel.org/all/179545567027.246915.947299820828330388.b4-review@b4/
> Cc: stable@vger.kernel.org
> Co-developed-by: Brian Masney <masneyb@kernel.org>
> Signed-off-by: Brian Masney <masneyb@kernel.org>
> Signed-off-by: Joshua Covington <joshuacov@gmail.com>

I understand what you are fixing here but it feels like we are not addressing the
actual problem here, more hiding it under more complexity. It also eats more memory
for every single clock on every platforms, for something we could still be storing
elsewhere.

The problem is clk_hw stores data it really should not. Because it should
not, CCF poison it to make sure nobody does uses it afterward.

IMO, the short term solution to the problem explained in this series is to
stop poisoning the init data in clk_hw. The framework did not allocate the
data, arguably it should not be wrecking it on purpose or otherwise touch it.
Just leave it be.

We should however put clear comment/warning that provider driver should NOT
be using that or count on it being valid.

We could maybe teach sashiko to pick up on this in reviews

The longer term solution would be stop it storing altogther. I think that
would mean adding a new registration API that takes the init data as parameter
and provide the clk_hw in return ... them slowly convert everything, then drop it.

-- 
Jerome

