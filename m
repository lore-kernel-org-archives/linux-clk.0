Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305955;
	b=zF6qBYs59EefvuOvaxTyPqOvYuvdZJUoaoDzUOT0xZORTRV04CCv1KTddk/o3XKsuWfN
	 SUWRcsoeqBfipi3LsGABKGqiyK0viIWToP5FH1DaKukzuinrxWHBWXg3Zgnw2WDkCBg8K
	 dBwrcXW7klCq9S+g21qp4HwVEn1rhEUjk/+09KgrU6oz/aIRaBYlBD30HlC5ShKl4Is7D
	 wRKTIdiOxl8GFSfoqBoSOlDtxS/CAWwpbzwFYG8wwwUak+ZLVRDDUrL76JYkGUOrzZmyG
	 x6kWZNnaEcg9xZqfrpuu2qwXRedrBUrpXGy4+6zfqdJqmN0GsCOh4+e/hQ64QuYNJZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
	b=ydto4octht2i54xozCsGVhELZLeEItWp4AjJLqAHa6ZITbNM4eTOKY9y0ZhXehn24MCj
	 ROGaSB7YwlhbI1XB4F+bK0u9Q//bJm0F1U79QdAqv/ZEy8W8wiDI16xcXe1o4kIzRoYds
	 S8DDAQjPfd6g+8MNmIZHb7L8F2JYoRNgydOAIU9sruxCmK2Q0ohp5nH4Lk0WRrzWCtju0
	 UGzdvwttNF82jjf5WAUCM9VTPMbFLqIj0m74+nLNJQdqPw5fRN8wJ+C5yATfOY6SNBCoa
	 djQoIynq7Ak//veQsGUCDd72J82vdAO7/TBQ5dUskQpeQnbxKOnHRJX/3zzxFIo89oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fUj3KQzI;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAE3606A33E
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 13:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAE3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fUj3KQzI
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10922822f8f.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 05:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305953; x=1796910753; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
        b=fUj3KQzIEXitaIGTIpwJiFw4/C/hywD5BwiMOniwXlCA3fscgSeiTvjAezFSi3YdYr
         l5gTJ6WMw+SZsebcAkAce60f57AhubViOpHl5wLeptSDKXIiVEVAXddwLlIoXzrYH7WY
         A4uiYWyYEoeSjGrQdcn26vuavT2EPkK+Yk8+qBpmMLeYqfXL+5eR247LDftKjJJvNKeA
         wQvtfub7/DzWsm4xWvsTIwGBXAnuMGuggIU+98UCsRLr4k4clbthcemvAFACi7DYAXeE
         yYGosU8LiL7ZfaX1MO1328J8XU5xtw03+rgrhqXsFjVbPWRBtXXdtiqKP0LMlK2x7b/b
         Waiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305953; x=1796910753;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
        b=0FEqUbPrXe+jCfhigvidQevuSKjfYLsd5mabDQTW+OTorgUQvkvx5Cad2+ipWpSVxe
         VVp9HrwgoLFcqwO0nC3ZXIrCMevQkr2lGu0qIW/O1owX4WqmaALc/moBaZvzflBDWTt9
         iL4gCidVxFmjPzDUYE9hKTBv9gj7QKxNqrG97eJSEtRtimNeM2/aaGS7EgBdjWPitMQj
         u5aafU4qLzxqk6xKMXrodzlFqnEqcyNnliH2pqdPvJn4jZ0HeJn7gqhfUxyAH8WpFRF5
         MfaGsXeHlzTZkcyaT7UbNvk7gMVOKV27WnkGlq/vscZmYEeIxu/e3UFLxY2eo/1yvFBy
         HFqA==
X-Forwarded-Encrypted: i=1; AL+hErGE8UsB4TbR5muGFI+69v4ExG/XPd+6jdOUFPvVc2yMZJ9nNRJhVihOuqMSFWNNDsICoX/BSmjLZfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WZZ8icNsAsPstCkGHU1MP6sw8qGaj7VMdLBDX9Y400zEdR18v
	ZUzptre6ELsje7dRZaeyfyDlKMD8ZbpkkRQWNoP/LWw/tEA5bMRGDIURY+xDZQkrYrI=
X-Gm-Gg: AZFdTZfrrgN7cdvjE7e7CLpNhnV1p1VLG5waieEwrXrkEEuIHDvdsK3hGvVTp86fotu
	//JYtp7SYHoKkY5IhRoVmvpKZJ0Gbc1JtXdcdswtBpxKIkx6mf7mQMFqJykikUorHM6MWPI9qTp
	Fm5qEBFjZNm/CwK7Onf9bQ/ygNZjVcYzGCXmOAGFB9gw+ketUyaT9ffY9i7WA6JHLtu9GJGCzlX
	VUlFCPP06OpNgan1T7GtlxxvM4Xcu/yY8T/050ssS5NFSWa/3Gfsn88Su275JMfwwD7Ocf5owns
	ADOrBl674Cfp47vqHesgfiTLtw+PWdoZAogpri+cTVkzgam/r7TlwTovzhbROgP7dn7PunnmFwB
	muxnppjfdRaFu+2RjfvJpn035Pop70WAX+S2HSXH+S9etU/QNnh9k62pkG6CDnJvyfdXBkfZnRT
	pu0p2ljc+F664hich4afJtmI4e7OMKA9yZisD/5ovg+IFZIufe8XNYvcaXTpHQo5U2jwyTuKVWF
	Ju6bFZXYeOv4AqMIPkZDM6No9IyiGQF1o0pplKBbXz3qjU96fJDnC59HV8JtixyLkz5445s/V4B
	PO/0jyy88DucWGbZWtYZVw3ekTHKnJ8vTthT3gKSuRr+Yar85nSbnOhP5xlj/NDieqficg==
X-Received: by 2002:a5d:4d4a:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4abb5fa133amr61218583f8f.57.1796305952966;
        Thu, 03 Dec 2026 05:52:32 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm15750607f8f.32.2026.12.03.05.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:32 -0800 (PST)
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
Subject: Re: [PATCH v4 0/4] clk: tc9564: introduce clock and reset drivers
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
Date: Thu, 03 Dec 2026 14:52:29 +0100
Message-Id: <179630594987.3767986.1784199712519828196.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2478; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=DtolJeWlk9Lunkw01cH073D+itgJKjkE1SWbh1+6FtY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCJfJFzqyme0r0Nv2yuX/FjyNgNYvoTlmPwp4ZfqtkO
 j4nGM/rKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQW7GVk2J+R+nnLyeh7B9Ic
 +KNeZMaulJ4458Ks2JXpeTZOxZ1unQz/y7mZxDzTbl2c/3PVEdcWH6kdua2zpgombH1/Jmvl/6C
 1bAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> This series introduces a devicetree binding for a clock and reset
> controller, along with a clock driver and an auxiliary reset driver,
> to support the clock and reset components present within the Toshiba
> TC9564 chip.
> 
> The Toshiba TC9564 is an SoC that attaches to a host system via PCIe.
> It includes a PCIe switch with three downstream ports.  To one of
> these ports an embedded PCIe endpoint is attached, and that implements
> two PCI functions.  BAR 4 for both PCI functions provides access to
> registers controlling blocks within the SoC, including the clock and
> reset controllers supported by this series.
> 
> This version of the series addresses feedback received on version 3.
> It includes adding an "imply" statement in the Kconfig for the PCI
> driver (located under drivers/misc).
> 
> 					-Alex
> 
> Version 3 is available here:
>   https://lore.kernel.org/all/20261125202141.1288493-1-elder@riscstar.com/
> 
> Between version 3 and version 4:
>   - The reset driver functionality has been separated from the clock
>     platform driver source code, into its own auxiliary device driver.
>   - The clock driver now creates an auxiliary device representing the
>     reset controller.
>   - A few definitions are placed in an existing common header file,
>     to define the interface between the clock and reset drivers.
>   - Reset IDs are defined in a header file separate from the clock IDs.
>   - The three clock types implemented by the clock driver (PLL, fixed
>     rate, and gate) now have distinct zero-based identifiers, and are
>     no longer represented within a single clk_hw_onecell_data->clk_hw[]
>     array.
>   - Clock and reset ID symbols now have a "TC9564_" prefix.
>   - The function that formats clock names using kasprintf() now has the
>     suffix "_alloc", to make it more obvious the caller must free the
>     returned pointer.
>   - The clock driver no longer *depends on* the TC9564_PCI config option
>     (for the TC9564 PCI driver).  Instead, the PCI driver *implies* the
>     clock driver config option.
>   - The clock driver no longer specifies that it prefers asynchronous
>     probing.
>   - The reset and clock drivers have separate Kconfig options, and the
>     reset driver config option is *implied* by the clock driver.

It needs to come before the clock patch is the series then, for the Kconfig
symbol to exist before you reference it

-- 
Jerome

