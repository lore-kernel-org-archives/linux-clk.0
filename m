Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315059;
	b=u3W4V7K5JKL6ndoWlY36rJapyA7WYw17Rc71F0e9Xg6FMfsO3gB0+hQNp5CaDNGd9AGR
	 /XpR73BbuhYSBb6ak+QUY6F9Zgg1IAkNDjVTXrIhfjMD96OADUF20SFLlYKzWIJSG5NCJ
	 LJpfzZw1jbMb34SG+rtYA2O/xx5UpaQNaPADSOrmflcjg1Ac5a/FXuJc+f2yV1pu00TNF
	 sw0c2nx/kNNmdSPMbReyqA1XXVMaaIeT3TLZE5VBe//tw3bsaPF1NqLrlUbGsLQUbKaf6
	 w2nyKcAEMM+C2kvBNVr4xAP658PTiYSi4iFg3ynS4W2yLmsZT/OcCL5jtqoXcDwnD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
	b=IIeXh4Z0cq3768rS3537tGgHRl8VR9vvLRmMSlbeUgi2DJxHJ1zNvcg76lrC37W1Oxl8
	 gkhODd8cSNQFt8s3ifx3Jb+5Dkg6ZyxUS8ZR1PD2teSuF2WjUxqCB0kz0U2v/FVYz3c0U
	 Jkw69/PbDHjgnhio5VxRkPai9dT1E7rlqad3UfAWKL5VaA8qlZs4kEajcqGLPIwtqDxra
	 k0+RI4r9MvQdalJeI+BuAfPTeQBhkWmHns4CRaC9DctvClPUT2TlmHkeHkFvF5pAr3UzC
	 GQ1z/vhk6O5xQ+VQi65ijHH2bheQiiUL2g43xp0w6J3IXK9CIJZG8D2i97jTYqRbgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu4xNEA1;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B958606A320
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 19:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B958606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu4xNEA1
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559e9bf774so545517766b.2
        for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 11:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315057; x=1798919857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=Qu4xNEA16+NiBzFLkNMnltwGJggCdczgIlaN4ehYAhKDShEB0c8ZXFdd16LZtPOHPp
         PiyRD+rJ5qsVw3xzm8UTFfUrBh8KRenFfO9Ks/bOi4WYluXcY8cL7f1BrwYXWYWcf198
         MyBX8AhTgKSkMyD7JEorDoHR7qQAeR5KFw8IXajeicDZZjOu0KXy0axDTvRshHRzm5Oi
         u2YbmLisUI0hIQX9FmsmrNjcOfmxuQi6lQ4qG2ujF2gyPM+wuFWObFdt5VlpHHlX/sHA
         lYl99flR5rNW2UzeIM2N5Xb8JcXGjS4X0Rm5lM7EnE/eQczT8GoHAUuuiN1kHCLFyuc8
         unbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315057; x=1798919857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=xsxPPVzq717/28EuTCaQPh8OdxYdzSGNL9t1w2RFljIvcGHdzcHHgzqz4toJlHsxoo
         AwIr0vdiKRU1/+T736n3uggD4JYZr1//MBP1KP7ruFKkFHoyDcTSd7Z30tMqYTKZ8BZa
         1AWbFv9Y3MxxceWH6I4kZeK0lhVyaJvYEp5MVmX/EC2wCvxWlSjvOWkMbQ8wvt4qBmVX
         tfg/frFpVZ0KXA73dE2flZF+ojqYxAFkC4c927a6yATGb2dqHo8LTKWC+lLAYGCXVr5J
         rsDjUmDub65CNquALpJVf5LkPKCvSydck/RgxMSZ4Gi93dTJDDzxTP9Vv6An2Dj9nz1c
         upfA==
X-Forwarded-Encrypted: i=1; AL+hErG1so7uvVfDEHwmJcS36uXj4+fyJjwVju3+ZQDKt1URUnYyZu6Af3ME3U0sNOdfnjVGsvRe8pHTI3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIzSVnijEVuh+rc2bkesFE3Ez+qdDsWtHK8B4FZoaNtKMX8h7m
	4/H9vebCFGVLIjERINoxEeuBqIbiHVbQOrAom+t9MDJnBcomxOEVerQg
X-Gm-Gg: AZFdTZfvu5mnAIjtjlaOVDczl7UQJFhR0BCPis8YN+bL0aM9LX+7uQhbaDy1oNlq3wP
	EJTUyPr57VrjNsdKnBpiW90kKda27bAH7qNf4FgHbh294mHIf8bdjY1Baz8mb3mpKL236nUPDIu
	EbpcjnBtz4tT3HgYvRi5nAPgX9+vQ/s+MPHozVBM7BzcTSQmeWT58w8MVRRucL8xTsowD0fPOa5
	MDAqOOOziKGo6p7lKgVXGCUg8XFLZudNjA4qI8ZU4KF06W9R+A4P0c039FT4KTSryK/tdWFKZ0b
	uRazypUpBn2jyDcY0Pzq+iaf3Db0tROmazD8n4ijOBV0xykc3aOKoZq/TC5xvArYMfhdMaXaA80
	jO2jn7qnmkytjs1dqJ58/ryg+vp+d4g+c0HGabQRTmvcx/GDHURe8zy8rWRgXtt63oIvb0Gu4Kt
	INUyF6k0rx/y5c9b/Ny+GR/T/7MVWj/zgLpMYTyIuHLR5j19rT3LTpgAwhy5eYw/TRyNNdRPd2r
	ufxzti53d8foGVJ2rNGXXiouniyp3B0nTV9hSbsgJ7WFkhOFcCh/ayPSKvKx2Qd9Ky7PzwsniIo
	/6Zbwitmz2N4LonsKH2p6+8DCwQspP4qi3kBJu9z2LCazsxprZHNICyOwVTGoSTceQPytAkRxOE
	pQMTw/TEX1NXI6Q==
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c59ea82da53mr849390966b.43.1798315057211;
        Sat, 26 Dec 2026 11:57:37 -0800 (PST)
Received: from localhost.localdomain ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm627920866b.5.2026.12.26.11.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:57:35 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	Sam Protsenko <joe.skb7@gmail.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
Date: Sat, 26 Dec 2026 22:57:31 +0300
Message-ID: <20261226195731.2164182-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com> <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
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

On 25/12/2026 08:39, Krzysztof Kozlowski wrote:
> So maybe clock should be taken by APM/ACPM device? Does the firmware
> operate/needs the clock regardless of kernel driver?

Yes -- the firmware needs it regardless of any kernel driver. The APM is
a separate always-on microcontroller; it reads RTC CURTICCNT over APB
from its own power-sequencing handler, which runs on coprocessor
(WLBT/GNSS/CP/CHUB) power-up independently of the AP -- before any Linux
driver has probed, and while the AP is suspended. The consumer is not a
Linux device.

There is already a Linux node wired to this exact gate: the RTC
(rtc@11a30000, clocks = <&cmu_apm CLK_GOUT_RTC_PCLK>). But it is
status = "disabled" in exynos850.dtsi, so in a default config nothing
claims the clock and clk_disable_unused() turns it off -- at which point
the firmware's APB read stalls and the SoC warm-resets. Leaning on a
board happening to enable the RTC to keep a firmware-critical gate alive
is fragile: the firmware needs it whether or not Linux uses the RTC.

Modelling it on the ACPM driver instead does not really fit either. The
Linux ACPM support (drivers/firmware/samsung/exynos-acpm.c and its pmic/
tmu/dvfs clients) is the message transport to the firmware; it does not
own CMU_APM gates, and tying this gate to its probe would reintroduce
the same probe-order and AP-suspend gaps -- the firmware's RTC read is
internal to the APM and is not driven by any ACPM message from Linux.

So this is the case CLK_IS_CRITICAL is meant for: an essential clock
with no manageable Linux consumer. It is also how the two neighbouring
APM gates in the same table are already handled -- gout_i3c_pclk and
gout_pmu_alive_pclk are both CLK_IS_CRITICAL for the same
firmware-owns-it reason. This patch just brings gout_rtc_pclk in line
with them.

Thanks,
Adil
