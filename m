Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304557;
	b=c5iFl8iQd3sULrQ5OaLfwCIC/KjAecf/w1w/5mbIZE4AIilbVd9m3bwfbEAoRNfAn5kb
	 XJHXE6RWsaR0CBHFaDMLNb3HtNMmb2WttecjoJV+0zgZ5A1BabL7aDEqig0zgzQGHESD9
	 lfu5SGKV2xjIQwzNJeaKUYIZ7jyZeUpqZLri5Fy3EFeydJM7vcuRv4E61oGN32IHDK1oT
	 LcoxjbwHmkGxp1QUKGL+EwpyxBfGPWWJuX458Ezn12IphnseIDkTJtFRA7YQAp0Bztfzh
	 nmFeDxmRJQSwNThPi5G/zUD1rBrJWTEOQdOWgX3hAGf9zR4hT9BSYoM07xrI5RROtEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fcMSNJQuqcELuK8hZvigyH/TihrJ5YI1GqKXftZi3kg=;
	b=gzBt2/hEZ3s9NQwubVFK1vzdAhUwke4B3b2xVOlTg/Av1SNhy59J02b2o8s+uIQ6hkYF
	 6vY0dFsTnN4KcO8Y7Os2nnPZB6nuOLVEkERlHfAcFeb+Gh07YaoCVM+P6eRNDJW78iUwr
	 a5a3bjmUO+bcFWWnOJHEsnreuVoX8SN+nsl2EiKLW2Oti0opvhNNjsddKhsaQPc79BiEV
	 ffhFLgt6o4xu/QYgUv7TLHVLvD1mHCUuULJJfId03efuGiFvsfkoOjJAArF0RPxHBXA9J
	 ezxSaxmzVSUY8TpXBzKWxUim/24V8uxjm8gsxF90YfJ4PkfKiHTo93r9X9dvXHdTJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dg0MwuPa;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794EB606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 13:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dg0MwuPa
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so9115253f8f.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 05:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796304554; x=1796909354; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fcMSNJQuqcELuK8hZvigyH/TihrJ5YI1GqKXftZi3kg=;
        b=dg0MwuPajGrWXS/9cMN7Xa189B3rnlYYWl4Kt6kDK3q3hUKmESGnWx+OwH3E0K9m+G
         CFAQQ1g7aeuatSmvoOPAblMjz0hhc+voN5drcasybsmw1ZXfjPOuDzhKhu6GpXJhZ7vG
         fH0KhQ8iyKsnqvOUx8H9BROnfsIRs3GhgFyK49Xp20DqK6sNg3RwA7AONNsVrKFcgRaS
         mwY2v8Wk8T86PKQFL8vSmrPZVkEGkvP7JqgzUSsjsmS0Gq3rHGPLhbZyKV5yaXl/CFdz
         /3+b6VIjA8la8QO5LWgp7xyi5BUx0oRRhsqM1/jpVgxDn978VOY1UGdK78U/Fs2CelGT
         pFhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304554; x=1796909354;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcMSNJQuqcELuK8hZvigyH/TihrJ5YI1GqKXftZi3kg=;
        b=CMVYxpRleQNQJ9y7/ghRC/7wCiYoNteJPG8SvJxfFZePztkgDyfEvAJvyWfycnratc
         tc3P7nOy1tT1mNtEaVeGaje4NGv2T9xMP3gANUZbm+Yssgskuuk7l3c5qPMHgqGX2V/Z
         WKrhgs0z4mk4JCze3XXTL/jvw07bzwHeRfunFJ9pUXDU7WyukTxED8ubISGBaE8cO3jZ
         Cf/otQcqvnt8o5T4Tna19NSFfzGpzyS1tM2IC96XksIFbKf8FDV6Dpwza38/c0JwOfDu
         ruxDG2PF6wBnERw5WlpDF42jF7qJeGk3P/HYF7A2BUGVz0cy7wehuQsZtzSF7eWmIg7c
         lT0w==
X-Forwarded-Encrypted: i=1; AL+hErEbzG12ca/3Xp4p2/ymA02Nb0zh52HdWGP1RsBCwb551hskc4YFv3hoy7loeFLEQbC1nKY99qXjwUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bZK3H4BM5h1jobfvkc0qhhuolc1AsK8VhXSnXR2hFwv/Zu72c
	PgA7J1lLgejw8p+HcnuNAC6B25na0acClhosIA8nNnKM+bd+9ewBznBPQ3qjoG1vXHA=
X-Gm-Gg: AZFdTZcn+nC0J4OOuQKszokusQoLJD7WrmJ68Kx5X++JaYDQOMM3j1rdIfnP/DHNUim
	qCNloECNu7rEiEP/M4XS4MTTmZ/0ivfvIa3KDuTMNVtnFOLLdyq0ObkWage9UyGVTEx8BBejdE6
	gjsVnfhW72/tfNoJaQV5hu1EKBf+JsJ4rmkMsM8bDjunvpXcPGsVOG0z8DFHqP5qTiFGHI4cVHS
	3caq4ILq9RL9KoqJIOtK58mMg0G4mgbEHG1EomL3iImpni0uS+7FQ5POBaf1+70GWMCc4VPHtNk
	UxtrircSEnG0oQgIiezVCso8AbyxqcpJWYqh6CCwUsnIPtl4R5skx72I9Mnpk/U8qF//eRvFBNt
	aa95NjSqL87kj/lfCi2DKU75I41/7n4WlxzNE0TLmW9zzgiM0R5MLyXZHwIdqI6N56xZcYGJEvu
	O+SUqVpoDvRy5lBrtAqTkIK7fTkCwhbWagrCAabxtHHCDsjI4/goxm/1tWpOQQgiYnzaEEasXeQ
	6fhLKRfE4v3wWcbyOyu8yH04LPDjbhaK+lmjenj/KoDRXHhmO2KscsDSCt8X6tT8uQ/0VeCeNYa
	B+OC/dWSUymCX3VvPBIjaArZInXQ0iIsmpx1GxQsXzzNJJnq
X-Received: by 2002:a05:6000:2003:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4c7d3ec3d4dmr21543481f8f.7.1796304553834;
        Thu, 03 Dec 2026 05:29:13 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ceabeb4c7esm6368635f8f.18.2026.12.03.05.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:29:13 -0800 (PST)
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
Date: Thu, 03 Dec 2026 14:29:11 +0100
Message-Id: <179630455194.3767986.11607648073194181268.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6440; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=c/Aji0G5kmpbfPvcYemDsBumQrjY1D81mN/IPYFjVL8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCeSv0O79kbWqrv3flyR6bF0FaQjdPJ8zbqvyDRY619
 G7trx2tHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhI/0NGhuWFn66J3zWYL9yY
 +rPI9PyXUivblp+JCwJSmGvefVQ5upPhJ6PB/duXzj8W8b//Re/dwyt/WF/VHWqes1Nl7p49Gbu
 53zIDAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 12:22:47-06:00, Alex Elder wrote:
> On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 5 potential
> > issues to consider:
> > - [Medium] clk: tc9564: conflicting OF clock providers registered on
> >    same DT node
> > - [Medium] clk: tc9564: premature kfree() of reset_aux outside
> >    reset_dev_release()
> > - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
> >    COMMON_CLK_TC9564
> > - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
> >    multi-instance
> > - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
> >    header
> > --
> 
> Summary of what's explained further below is that all of
> these are legitimate issues that I will address in the
> next version of the series.  The first one will take a
> little more work to resolve.
> 
> 					-Alex
> 
> > commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
> > Author: Alex Elder <elder@kernel.org>
> > 
> > clk: toshiba: introduce a TC9564 clock driver
> > 
> > This commit adds a platform driver for the Toshiba TC9564 SoC clock
> > controller and registers an auxiliary device for the SoC reset controller.
> > 
> > 
> > [Severity: Medium]
> > Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
> > auxiliary_device_init() and auxiliary_device_add(), which are only built
> > when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
> > references when no other enabled driver selects AUXILIARY_BUS.
> 
> This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
> for exactly this reason.
> 
> I ran COMPILE_TEST builds on a bunch of architectures, but never
> saw this problem.  It looks like this already gets enabled on all
> the architectures that allow this to build (arm64, arm, riscv,
> loongarch, arc, mips).
> 
> Anyway, I will add this select statement for version 5.
> 
> >> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> > [ ... ]
> > [ ... ]
> > 
> > [Severity: Low]
> > This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
> > be unused leftovers from splitting out the reset driver, and
> > clock->gate_data is only written in gate_clock_setup() and never read.
> 
> Yes the lock and reset-controller include were detritus that
> should have been removed when the reset driver was separated
> into its own file.  I'll fix this.
> 
> It's also true that there's no need to store the gate_data
> pointer.  It gets cleaned up by devm_of_clk_release_provider()
> and we don't need it once the provider is added.  I will drop
> this field from this structure.
> 
> > [ ... ]
> > 
> > [ ... ]
> > [ ... ]
> > 
> > [Severity: Medium]
> > Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
> > 
> > Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
> > and gate_clock_setup() registers three OF clock providers on the same
> > dev->of_node.  Because the PLL and fixed-factor clocks are wired as
> > internal parents via clk_hw pointers and the DT binding only exports the
> > gate clocks, the extra providers mark the DT node initialized and run
> > of_clk_set_defaults() before the gate clocks exist.  Also, in
> > of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
> > gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
> > instead of -EINVAL.
> 
> OK this was something I obviously didn't understand.  I followed
> the suggestion of setting up multiple hardware providers on the
> same device, and now Jerome's "That would means have a 2 cells
> controller" makes a little more sense to me.
> 
> I'm going to have to look further into this and reconsider how
> to implement these different types of clocks.

You've registered 3 providers here on a single node but all you
can do in dt is <&clk N> and this will basically return a clock from the
first provider that does not error out.

Even 2 cells is way too complex for the job as I previously pointed out.
1 cell is more that enough. If you don't want the provider to expose
all the clocks, you are free do to so (though this is type
of filtering is rarely correct in the long run)

> 
> >> +
> > 
> > [Severity: Low]
> > Will hardcoding adev->id = 0 fail when a system has more than one TC9564
> > instance?  A second instance registers the same
> > "clk_tc9564.tc9564-reset.0" name on the auxiliary bus and fails in
> > auxiliary_device_add() with -EEXIST.
> 
> I mistakenly thought that this would be unique, because
> each TC9564 instance would have a distinct clock device.
> 
> I'll add an IDA to assign a unique ID value for each
> created reset device.
> 
> > [Severity: Medium]
> > Can freeing reset_aux right after auxiliary_device_uninit(adev) in
> > devm_reset_setup() and reset_adev_remove() cause a use-after-free on
> > adev->dev?
> > 
> > Once auxiliary_device_init() succeeds, adev->dev is a reference-counted
> > device whose memory must be freed in its release callback.  If another
> > reference to adev->dev is still held when auxiliary_device_uninit() calls
> > put_device() (or when CONFIG_DEBUG_KOBJECT_RELEASE delays release),
> > kfree() frees reset_aux before reset_dev_release() runs.  Moving
> > kfree(adev_to_reset_aux(to_auxiliary_dev(dev))) into reset_dev_release()
> > and dropping the kfree() calls after auxiliary_device_uninit() avoids this.
> 
> The adev pointer refers to a part of the reset_aux structure
> (which also contains data not touched after the auxiliary driver
> probes).  The lifetime of the reset_aux structure is therefore
> the same as the lifetime of the auxiliary device.
> 
> The auxiliary device structure won't be touched again once
> its release callback has been called, so the device lifetime
> ends after that.  That means the reset_aux lifetime should
> end at that point as well.
> 
> The comments above auxiliary_device_init() explain that
> memory cleanup is expected to be handled in the release
> callback.
> 
> So this is a correct observation, and the fix will be:
> - Do not call kfree(reset_aux) here.
> - Do not call that kfree() in reset_adev_remove()
> - Instead have reset_dev_release() call that kfree().

IDA or not, please use the helpers provided by the aux bus.

-- 
Jerome

