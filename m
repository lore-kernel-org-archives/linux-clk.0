Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491248;
	b=Xpzrq0WVOJEVwJjnfwUAxcZH4OXdoMDaJW0AZ/vrDgA2/GGav+/JFZAbBJ7BiV9LBwFa
	 +b/FP52/hF8lsuT2WkvByot63lYKKDx0UyO797nIyhO3gGJ+u7BjAa2YEE7Gk2KdU3tK1
	 l7Xt2a4tTbshg7PeGbtH9Ryk4Kp1dXViTSo6ta+XWbqFap13P4iBtGMd2eJs0iv5SWneJ
	 xgJxkKnZEw0mLT9I40KTx4WEDj9q+LKSYvfp1SYNdRPpCDRHZkS8pPCD2tFnyryjjcw+I
	 5DRNuwKdm4kYzPTHIe2hdDnu4hCh2PR5zsbFpP23EzJpoAztMB2ZaLG0uHQY+HfipVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JF/yfQDzFOgrmceqsucw/FcnZkdnYEqPA1OoTgqQ+Ag=;
	b=EQmiEtROFvUNkzZDlmuvr+l+zyde0SafKT6soYA2mRPuzCRPKztyrjzftSJP+EhQu5xk
	 6LoWkP/6X3ia0dzQqufDooxbDoMheXDRMV++3FYKOTyU9jFW6XpuQ5o5XfPFSoAclRlUy
	 Sk5Xfzcx7VYfIrwsf7q1m9Kekq6BJ+ZpXvsOOSAbVKtxBnd8l3s9HL+IFACj784dFUo/F
	 UxcSl73yDH9XhHthlcXabfB97rWAXDc0TE29LguPYdVGqwftUwiv/M3a74e4Yhouq42np
	 yGb8lxsBd8Q6p6oHfqbiO7hZX8+wloahkWYr3UHQ4lpLID1SYi/IMLu1fQpwtcrD54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBr9KItU;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C834606A32C
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 07:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C834606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBr9KItU
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5688a6079fso110063066b.1
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 23:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491246; x=1798096046; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JF/yfQDzFOgrmceqsucw/FcnZkdnYEqPA1OoTgqQ+Ag=;
        b=CBr9KItUO+s7jmXqcgXsh8seaaSg646PvOe4u+H0LmUK8185x7USqLD4cbXkoKYuwT
         a1AFoA47fON/EUEjV4EEeZw+t1nZ/UnGJKfxs0NvLzDLH+MA5nq5/ZC+aYcZ6+TTvV7m
         VytCp21wbW3I4dV8KPbMMUA072MIo7s21Or3G3NvaVbKDyqFYNINN1t08Kyl6PRB2qGb
         29WprM07H4ZO31AKv47mY1DQJYg9atOJa+k2U/ITpsKYV3alMRWtoQYBVcnbXIAu5c6O
         m9bYD4lPoNv/LrGb1Exv0it66IbFc/nk/GBiqyAXzv4WmwoY6NVytr+NT2CR2Zc2Mqe4
         vIZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491246; x=1798096046;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JF/yfQDzFOgrmceqsucw/FcnZkdnYEqPA1OoTgqQ+Ag=;
        b=MUtChj3eQUuavRFIscBKQKoj/REhMzwozqp8sFOemcZVgZooUMg7mgdngSVciLPfih
         PVDT5TV6CYpUO9XEAFCikZZyK3q8bIOVwSTA4JkXc95ekqweGODkY7etYUkJxTkuYOux
         8ki621swRUNU0IOXsjaN5EYinsqBPE1WLozEgf/fqXTCkPBILb1zd5vWbqbLqjBU/YHE
         0jswH5Qg+uz7Y+MYQbWiWGVxtPGr6imw99bviI4vRogWrf0Gu2klZSpsKmK4f8g2+UVQ
         RS1ROiJqUnlVWO+A2LrSyuxqR1h6LiGeG0hE6dAMgbBJEKWIBcFT1mmVC7TMZkJEwtaB
         xt8g==
X-Forwarded-Encrypted: i=1; AL+hErGKgBO8zMKEI6ysCm4l3cnsTXqGeIUmzu8O0yFyeEvxBTjgLBtwK4SAR9Oy5tdpdsKMHXIaV8G0o8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmdKpVOwL/qPz6v7dQ7tg+DkGW28KLtC+YuBkoVEyuesPyH2Eb
	E4dbyDLQP7mfvmLSP8LJhe9hr+s4+kECZRBVPycP3fYfIOogITR8bJ7d
X-Gm-Gg: AZFdTZd/bWOLMJzOyNmCa0tq38SPa5N9wgFby81fme/gDw7XEwBfZYZaOFrAYdSi1fX
	VpHaE5MdjSSwFLSccbclOernNGf8lbaavaLdh06XUGBypxJnLi82lm14JsYA+IByKWQ2flzItHl
	KFZoQlKDlEvMDM2nWALXiynqWKrAgU23BJY8e49Dx+1gaOw1cwa46xEDP1bTaOmAIwn2XvQNPfs
	y8TfnVBfZJOu4DvamgjHMIjvtXvOMf1AI9uIigHlcTqcCd14rHxeVnWbt+yyxjEZ4/bHeJpdQZ7
	SKHjxlVoqUaxoIlHZN8LgSCklWWTmFR4GLGtIwTXbv9eevuGlUBPMy1j5VcvqP+nU7+0X6OpF+J
	pvaMOfJFSmxMhDoY1SjgxozNvThGQ4K/+5YL9HljLlypwOWskphf5hijV08iZoHZocBGqM18lvT
	rxFlt2bguCHoK86WwUkGM2Rv4CZj+GQloC0GGo57VbeAwcriiyusRuA/MSEDkWQ7JLXWCvziIK4
	o+HwPM+uOjjbHDcyE6lR8OzoRo7jb+4mLx8jB6qf/BUnzGlwjUYade8mjN7I2iJ2yVQffsWK85q
	c7fPy5X5IDwj1IK4dNXj90/W5f47MU6z1rnZWp2rIT0WoRYp13RLAPSdxD8wCJ7hFTtNquJr8Ne
	/
X-Received: by 2002:a17:906:794e:b0:c56:854f:f80 with SMTP id a640c23a62f3a-c56a36d9d72mr65605066b.10.1797491246042;
        Wed, 16 Dec 2026 23:07:26 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm144427666b.17.2026.12.16.23.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:07:25 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Thu, 17 Dec 2026 10:07:23 +0300
Subject: [PATCH v2] clk: samsung: exynos850: keep APM RTC PCLK always on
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
Message-Id: <20261217-clk-exynos850-rtc-pclk-v2-1-07194bd01b80@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RhaQYwr72FYlGGAKrSkRQIh3
 N0WD+Dy/bz//waenWYP92QDx7P22poA8pQAdcq0jLoODDKVVyFFhtS/kZfVWH/LU3QT4RijLK2
 rIkikRAGhPDpu9HIMP8sf+0/1YpriWjQ67Sfr1uN5FtH7ezILFNiwpLzJLoWS/GgHpfsz2QHKf
 d+/MH6wZs4AAAA=
X-Change-ID: 20261214-clk-exynos850-rtc-pclk-40db7202ca17
To: Sam Protsenko <joe.skb7@gmail.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
gout_rtc_pclk after probe, and with the gate off that APB read never
completes: the APM microcontroller stalls without a fault and the SoC is
warm-reset about one second later by the APM watchdog. The firmware is a
consumer the kernel cannot see.

Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
and the APM PMU ALIVE PCLK.

Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
On Exynos850 the APM firmware periodically reads the RTC tick counter
(CURTICCNT) over APB. gout_rtc_pclk gates that bus access, so once the
clock is disabled the read stalls and the APM watchdog warm-resets the
SoC roughly a second later. Mark the gate CLK_IS_CRITICAL so it is never
turned off.

This is a single-patch resend addressing Alexey Klimov's review of v1.
---
Changes in v2:
- Drop the "Cortex-M" description of the APM core; I could not confirm it
  from public documentation, so the comment and commit message now just
  say "the APM microcontroller". No functional change.
- Link to v1: https://patch.msgid.link/20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com
---
 drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/clk-exynos850.c
index ebcdde93bd4..a97098a1331 100644
--- a/drivers/clk/samsung/clk-exynos850.c
+++ b/drivers/clk/samsung/clk-exynos850.c
@@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks[] __initconst = {
 	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
 	     "mout_clkcmu_chub_bus",
 	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
+	/*
+	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
+	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3c
+	 * gates gout_rtc_pclk after probe; with it off that APB read never
+	 * completes and the APM microcontroller stalls, resetting the SoC about
+	 * one second after any coprocessor power-up. Keep the gate on; the
+	 * firmware is a consumer the kernel cannot see.
+	 */
 	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
-	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
+	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
 	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
 	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
 	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-clk-exynos850-rtc-pclk-40db7202ca17

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

