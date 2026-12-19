Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700220;
	b=azofuWTO5OmrtL5Cfa6ACScAK8YHSIsdIbIeZdug1uqH9VStxhTod4bAfhoOZU+zQFOd
	 Q+3RedysY13oTHT2PpYGslK/LPRlrTKswXJf7jK7sA8mTeXiuMPQj0kZ2/fLtJcxlMUO0
	 /JO14zYoAm0tySc4B7iR5ZZLKjb0tHKApYO0ndIQC9Awwpm0yXycZ9IwLQBh3MSQ/6k1E
	 S6MorTWbm/ojkgfdTll6BtVtXgQSkAbirHkZYQllOypxmZCVcN9UcFPatFszdIK2YF4m0
	 eYdTVLH8mz/ABfPNsmECrVlvZCrD9VNa4zjdRJN69QCYr2VgxSRNkr8Oy8dbyGQ7VWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
	b=B77shfz2w5x3fU/4N8lK2mIJsYFAl6QlejldU9w8MADcAQ+EC7wO/3ELHVLKfgtEWaLg
	 j4uBesGxoZrMa6niUBx6rnwljvO874zBCLnqw8hkpeFY/wUjSVJu95S1R0Ccpt+5hU67S
	 9OlHDzLlUXvD24IKaG95Oj2i+jFnf8nq72Z4eOKoFeJTin+MDircqz1SFK5qo0pmsSEZx
	 SXok/Lp8+65MKc5xCJhau0Z1GbbV7JayDfR0j6qLlFTHBfZk2sf4TlT0dO6Le27H0sfvk
	 djWihUobPdgbI956YPqpaO3LVjtJCYlOc5X4XvwiOVJtbNywAAHwh5IWaQM5MauDMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+Pmh9VQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91991606A333
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 17:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91991606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+Pmh9VQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso877534f8f.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 09:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700219; x=1798305019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=n+Pmh9VQ8d26Ts2nubyxcBa52BmLpcwXAERhUvzVnmncMHr/3vay+PKePI8Tjn58BH
         98eoz6OTQgQFVUnGLOVuQPGAKoM2m0Pd2l353GTYZqY/LyMUYCq7yYUxkPJNZaOX/XzV
         zpR4PWLyjUNLiOdRh9AuU+MKzGGtrJLghSlkX/ZDOTZoCuFkhME/r6GJUB3V4J4K83rh
         ZODBFJESxGWj7YHk/NvCOkzuvJ98fFI3fs1TCt2NZ9St/QKbKA/qoaGf8jE8s/+St+ti
         vrEfBbOA/R0XWeSxfpWseYvgpnYnnbydoR6Ig31iCLJiDOUzIuAZ3Wzsh55hZJQl0OKe
         tE9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700219; x=1798305019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=S1Oh0H9N7oqZNxFObUI4aAon6BzkVo2tqGjWJ+cKXaAfBO1ysrzPkZI/LYLGSiAUQo
         ufx9pJhiKL8AWNe5+l0UlexWc+3b6LOdVFFJgy0q0G8XqZyILC4jPZqk9Odg2wymFKrW
         Vdc3V3H7CDckiu/3e79MEctDVX5bH+W8QXuezTD0+DlqBKQf3UEmcaY5Vkl/sF1hSAM4
         fTJn5V11Q8RgJ0+ggUapVb+LAjXXgjA+YTOqNVbFj8q5liWDKGOPmwcM9aqPeoQK1oOb
         RQmZYi5DZhCfrG6U1CvGDoBDJ7YDEMVq0GW0abPL6JSHcUtJdH6/x2apR5i+3NJuUC2M
         cf2w==
X-Forwarded-Encrypted: i=1; AL+hErHYpktrQBfCFQD3DvhkheoU2A/sQI8+Cli/n4NZFXCrqPYNMXurTSh8RETFU263fdOrZ5B98qchQdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZu9AcN7BxBtDcxTeHsqjQf+AmbJuekWcotoEC8KSgYXlZNmt/
	M570w/zW/vGL+hT00fpFPSIc0leEXkI2v5MLeUju+RKfBF3omdAh091o
X-Gm-Gg: AZFdTZf3ZGZTTojyJWlfFhVHIA+CsTTysUE82hY3IcHS48Px6Qqrq9Fex/rUZvuslbZ
	uBapyT66aDy3Ss6exmPn9FmrNQbOeW7H8UHLqi5y8jZHH+bwBJnWGVtg0hrkmBiCXVaBnRR3skA
	HRWwsEaVVnj7JZOnSiB+vZabewjl4Qd6OmOHHo73bv43fLMSJfSf/m1WKUoPdu1SCycLC9RVXHU
	Se07SZD1I+w4YY6XBIIY2obyMM1TcurMQHQVYnTbYoOaN2cT7H5oaypivyyh71Ivf7dNn3jNmEQ
	HwgQi8FbeNWAUlqHXdzBGPILv8vEORVSfv9hKDnTzjVXnEWFSRckPyNhExO5FRE7Fel2cwNmDyn
	jxJW8PRPoB+tEj5QTWGynY5TfHDVG0K8i0nRT9MKDKpNHEWMqH7TFWC/52zdsZyNB/tvS/ohk7O
	b3Op9hzjopIBAfdnc/3BY5GPILw6+0+TGQk6mFo7GqfcBPDRkgLr4WtdWE7T/WskKCpkWAVs24r
	OMadrqoZ45b2Y5PmcCpdmco/26/nOW4T9i3D7kMyV3JlGL/KIgNigxsJ3GKMwPihF0kINmMhEdY
	dTJ0EsiCfqdHvcsvQsSf72vBvbFj7qtM/A6kxeTDlrfqE4C5AyUP5dSEDbwyJyD35I7AdFK1vYd
	E4LDqFBziYEO+Vi6bvQ==
X-Received: by 2002:a05:6000:604:b0:4ec:a2b6:1211 with SMTP id ffacd0b85a97d-4eee32f1c1bmr3782166f8f.18.1797700218817;
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 19 Dec 2026 18:10:13 +0100
Message-ID: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch is new in v2. The D1 CCU driver has no notifiers for
the Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the
CPUs run from it. The patch moves cpux to PLL_PERI(1X) during the
change and waits for the PLL to lock again, as the T113 user manual
asks. The OPP table must not be applied without it.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors.

Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

