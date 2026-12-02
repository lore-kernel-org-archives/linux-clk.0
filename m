Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212408;
	b=iiR9A/gbXXsRaT8iWE0gJbgkSVrCgcu++mzaZIAgmp7Q1St0CZXs/yzywrdBQ/JiXbsK
	 qtqQsIMfST9Uup9O8iVVgnWpky1uZyicHc6kAzJc7VjNe/CcfjIZY3fnfJHbRb80IswN8
	 hbmrS8SoaT/3nHKqyT2Q4Z8/DEghQPsIozPr8KrpEpjX4Ei41Cx2gYK+PaAXVvtCNrIP2
	 00vFP8bZA6im8DhgKo9o4unqvDubritdKEYNLLNOb3lQ3vtaSzjQ/tpjlFiS6iUfH/dIu
	 3GKjx6Z/Id68m/Djmy5kxAVaxCijgWcdJUefQsqGbTnI94Rs0syLkq1Rinoyr6tcetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212408;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ycuo5BXpjlTCQ0qugnuImpKgI3DBTZpashkPZp+2jv8=;
	b=aU51NbdtlnuiwZmZliilRtK2zyAnGbOLa33tITeI6+ZQ27rRWWDhl1nGn7n/76lhjtUQ
	 Cl4AJ620BS0GEXhBZAu/oxJLyMVMQF1SCQCGISZw5RHqMD9XmLiEZSE14p/jgtOO9hC3o
	 c5WN9fAiPRpl859BrBqvSaifMM+KQNZUWDS0h3DhiL3+Ut3AcMRXTzxOTD4bhtOJlOahV
	 6BRuaWUL7AGb96o0CrlcOfcmvtP48xtoCGLPSm1cS97YKAG0disNAAWdFHVV61Ne/ASSa
	 SMxigtv5XG07CVcWwLIBkPVktxawAODQyYkCtHRELra/f8k4P8h7cXabJZQowTJISSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E66606A323
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 11:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E66606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8260848f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 03:53:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212406; x=1796817206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycuo5BXpjlTCQ0qugnuImpKgI3DBTZpashkPZp+2jv8=;
        b=fN/Hz/ogguufpv+4b50E8FrSMDh/JuC6HuywLnLWLkZ7a3HZP0njIw1bz2Ly4yrFBv
         d68Y+HJfaAVsApYKbJ9RtGiZatPNQAJteBFnSeJlNap5nfSZQwmnQmwWt0mzl6l03DFh
         zYJHd9hntjmRgDGxteZpQWdsyDehrtWG8dSTJzBYbORyKDL73575S/gPLCQaxizAvrsd
         2Ss3nemBbK0H6e9rOLkVvENZTe4CUBbNC8ctRLVBlGAmXfNx+gKC9PrVGIRbVklCas67
         ktJvsP1favf3ZGjsjKh3typ3SfGGyNdn0a1uEDUl+qe2nMT0pecIbr1iPujSIZZDjxYV
         xvYA==
X-Forwarded-Encrypted: i=1; AL+hErFcMEnOlNQfFFPesF9Wc2xB2Y04xE97sbggvgnGpprwSCtShR8wq/nurzA0dK4NU6W/QlkjFJPwUIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mXjqyhCReHc/2d9dIoZDttS588HtWlb1FHLaF6jJHdvDHJDya
	zX7LOsUplT/9W3Kfni0pO9MNeHEiOP4EF5lgG1mRZbMz4kbul5341T5t
X-Gm-Gg: AZFdTZc7dec4tg/NHA5+1McZfZbrZSv2olnmZb7aq+pelEEtDt8Hlv3FIJuil1cnlzJ
	xFXzSHrM2jZm6CyGam+Dk8C5Novu3TTX3B39Og4G5Jmak1CaeQDCK8KOP8am7ZHlnpnZe+LdLB3
	f656Uru11s6CzIIpZITSlc8jLsu/NEgKUxKSKqctMtcQ1S5d3u6vLpNe5ecroyUgBxXCSlu1Pb/
	1oawS3NrNlUXAU8BmBgxCllMmxVArkw/GM7I35jLx9xO1D9M0qSr99m1Yl5HZ+azVzF12V5nCfe
	8Kgfu/1PMZixODXWJUYWkDV5oyGsgl1BGwUBAuYkrUslQnq0WPamBJiA5wXvJu+Tl2x5E7hAO/l
	Tq+K23OVlo69GkDw3M8ubfoqlc9vsS4sXwrB2CADrXnucLUHtYvcJyZVZAd0S8xrW7T/koDUVrQ
	abXQEmyi3zTrIGZBYys1MagoP/+2DzSySfr1ijyjYKkqrJCeesIcomNL5y80uZgx3x/FI6egpIN
	UsOa672phe4ZxYXlF97eXQWKFIT8DlcB8VeIijTVgAcHolwtyZI0+fwx6LoPwbNg2K1H4kloe+2
	RKe0LNtv4rvzWb5JaB12Or/SU8OhI4pyP33RmxLuDGUer05ioIMUIeLeekx0FPXRPhxI8HJH9Ag
	ozv/r5tWGqmR0ON5X7FU4gSu4
X-Received: by 2002:a05:6000:4908:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4be43dbd129mr32046920f8f.36.1796212405877;
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm81810046f8f.39.2026.12.02.03.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
Date: Wed,  2 Dec 2026 11:53:24 +0000
Message-ID: <20261202115324.269132-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

On T7 boards the always-on PWM outputs set the supply voltages: on the
Khadas VIM4 they drive both CPU clusters, the SoC core, the memory, the
GPU and the NPU.

When the PWM driver is a module, these clocks are still unclaimed when
the kernel switches off unused clocks at boot. Each PWM output then
freezes high or low and its supply jumps to its lowest or highest
voltage. About one cold boot in three hangs or corrupts memory.

Keep these clocks running at boot, as the S4 driver already does for
its PWM clocks.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Suggested-by: Chuan Liu <chuan.liu@amlogic.com>
Link: https://lore.kernel.org/all/b16d8f3a-0f12-4e0e-950a-854d28481519@amlogic.com/
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..2876d9a5499c 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -899,35 +899,35 @@ static T7_COMP_GATE(pwm_f, PWM_CLK_EF_CTRL, 24, 0);
 
 static T7_COMP_SEL(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 
@@ -1015,10 +1015,10 @@ static T7_SYS_PCLK(sys_ts_gpu,		SYS_CLK_EN0_REG2, 31,	0);
 static T7_SYS_PCLK(sys_ts_nna,		SYS_CLK_EN0_REG3, 0,	0);
 static T7_SYS_PCLK(sys_ts_vpu,		SYS_CLK_EN0_REG3, 1,	0);
 static T7_SYS_PCLK(sys_ts_hevc,		SYS_CLK_EN0_REG3, 2,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	0);
-static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	0);
-static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	0);
+static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	CLK_IGNORE_UNUSED);
 static T7_SYS_PCLK(sys_pwm_ab,		SYS_CLK_EN0_REG3, 7,	0);
 static T7_SYS_PCLK(sys_pwm_cd,		SYS_CLK_EN0_REG3, 8,	0);
 static T7_SYS_PCLK(sys_pwm_ef,		SYS_CLK_EN0_REG3, 9,	0);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.56.1

