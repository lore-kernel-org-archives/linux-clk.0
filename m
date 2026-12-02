Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226883;
	b=vK/W9EjK5po3sGDxLT9S+GVDJxfQddeUXpUBDhzoBWgmjuYWwUhS1toA572MR4mpW7v8
	 yJoS9IXEK9LSaVXnKkvE/TXp2qsBAXARRkfqbb6jj6bgDeGUuZiRWQ2/oLkdptFYYEMOt
	 DKgr7rtrwmbzDjCVsNWmt0sT06XVMBV3FvVq6XUnitLXzSfUZbhn76kga0WMIRLFYaf0E
	 LLy2tbW375gIk45n1ZaER/PNsWNIuQ7PJ20PdJOKDomITfn9Fku5JuGT4xfvjV+y3Tpop
	 qFfuuQ/3jWKN5RTL9lXZxku/ijjeVj1N5pDe1bqX61Ni8HtpZ5o2HnJlhAlbUia7tTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
	b=2pqE+9XcxhQaYAaUYBMNfUunVyjwT1zqyN2A3W4YNjnpEgKx4NFc2L50qc83LTJvwfTO
	 v/nzdIO7PbIBkaPTDZ9lpTMzQK6Fk8loDcYTd8uUiKAhAjWmCGGwnwduD7ixioTNLnMgN
	 AtRaHiaMZT+3rmQxdi6UpYp8mlnqH66JLk0+/Ejq6X+Yp4TTAx3fGy581hdZE4+DOJAao
	 EYasDLm0YK+DMW9JJHfj9B/8L5rUb7HcnCQTnotzN/JskckOe5eIeZcbwgVE4omVYyTiB
	 xYYjJQeRNffcF6lv0div3eX2Qps8gPF7vLk88d/E2Mye9iFUnpP2Q5z8JdV6ZeL7VKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NbAvW+tO;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41025606A682
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41025606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NbAvW+tO
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so11025935f8f.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226881; x=1796831681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=NbAvW+tO3AyU/d4rMN5lzzxJP26DlwqanWH6q92c41ogUbLPDxxnumC/WBsJo5KEdz
         reOshSqHGII6W0u/X5EwCiN00Wrn9tS3xzK18/Y8XJbiW3OdIL1/Q9z4PxeVK18Q9xJo
         rNLRoPF7WeA9VcnHB/WhX+kCbykpznK2zL3Yk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226881; x=1796831681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=KG6QdNoftKIyrRThGubuGKqfBIk1J551BL7Bs+YZC6h/dDMoAw/+0IdH1viRUJJ68E
         47IkFOO2nQwKW3e6rFyIbrsr4blUY8vwoH/Mm1/LpMAWjWB9e56kpElIq58uO3E+291W
         uxmauGU4XqXYlkU2XxxhCXz4Q8+BIiLB+z46zrTbLlQwPO3KyAo3MhymZNFA7Tkcsc7T
         EM3qWX2oJHfFOijnNemzZ+9eKFz1xkQgG8Ac1O3HSOGM1hNE8ej8zw0IiPVpWSlQzFZO
         rZIO7cCGH5h3ABAkwDcbkIDyIIWLu1qldENORwVQxOlmY3nUjvN5Wwbj4uorxchEiHnU
         CpTQ==
X-Forwarded-Encrypted: i=1; AL+hErGEfPWOJSKftB0+1ZAVqhVHf0g5TqZQnPgiP8g8LeSfl5VlLwafMCmp3aOtYzdqUiMdEf2TmJfFuR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZyjKKT0usgid4dYDwrWrIsK7chfFh8p04q7sSY4wy1j4X+QAk
	L6j/CYeJKRTw7UJ0xtZZ8h19QEZDcsu5YzGmWLR5vHYEPjrpFgQVwp3bO0jroQ24eDM=
X-Gm-Gg: AZFdTZdOkOJsmNDzMBpIyq+cCvG88nLD0GE8WMFe9oi/IG1PHBc9n3bi0ja5QBZZcUa
	BeRibSs74Njof9ZEfKpLJkpwnVyT9hHuu8r/IDZnkaIuDhiX17L8Qr2KM+03OlalbxUpprd9gLW
	S6BcW319OsLOdfJ5g5qwZWq3yxhFs4FN32lbdqKw3oymJbN87Y1H6dGVrNfFye8UyFJsZDS7cEY
	TETNSuE+VEBgnqoCmt7NVZpoFl2wpXRsUpS5O5HknLGoktyYVgfy6r1aZN69U+yN0xOKRXitUBh
	bYdMxQlLMYwoDM1NBzCPnzsw36rO+MF4/quFFIUNE+h2X6G2lyP88m8LEkufUOuGH7yK5cHIzSy
	NbCeSXEgjqghHFHtvVKp/Zqgp7Xs5jnC+jco7pYoDt+ONO7LYD6zOCLseukfYBST7r7o9Xbdmj6
	eGA4agNX8UIVCUBxWzNX8xIBQapjSB++Tucg+vDI2SV8OVxIO/wKnsJPwLcQEdJ09SBgQLK//85
	20FKUaNqd3cly+HTtnpqCrhtlAYIxIsWhZkc3MrOUBQzeZ7JDkxL8bnagDIJy09TJT2u9PtZwA9
	hLuORb16g9sdK2k97xIW0JNGopft/c7nr4GAPbsLwCBE4wewG6fWbzcJu4gPnbG96ImwXfoKMD3
	A9j15tMubr66khkc4Kg1r
X-Received: by 2002:a05:6000:29d3:b0:4a2:6542:989a with SMTP id ffacd0b85a97d-4abb4b85a5cmr49520363f8f.52.1796226880643;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	michael@amarulasolutions.com,
	arm-scmi@vger.kernel.org,
	imx@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sebin Francis <sebin.francis@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 1/2] clk: scmi: fix SSC spread conversion
Date: Wed,  2 Dec 2026 16:54:26 +0100
Message-ID: <20261202155430.918884-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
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

The spread_bp field of struct clk_spread_spectrum holds the modulation
depth in permyriad (1/100 of a percent), as documented in
clk-provider.h and in the assigned-clock-sscs binding, while the i.MX
SCMI OEM extension expects a value in tenths of a percent, as pointed
out by Peng Fan.

The conversion divides spread_bp by 10000 instead of 10, as reported by
Sashiko, so any valid configuration is truncated to 0 and the hardware
is silently programmed with no spread at all.

Divide by 10 and fix the comment accordingly.

Fixes: 77369b1e6a37 ("clk: scmi: Add i.MX95 OEM extension support for SCMI clock driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260901155657.6A5981F00A3A@smtp.kernel.org
Reported-by: Peng Fan <peng.fan@nxp.com>
Closes: https://lore.kernel.org/r/ZR6PR04MB375776A27E98F140534E8F7FE488B62@ZR6PR04MB375776.eurprd04.prod.outlook.com
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v15:
 - Add Cc to stable.

Changes in v14:
 - Add Reviewed-by of Peng Fan

Changes in v13:
 - Divide spread_bp by 10 instead of 100 as requested by Peng Fan.
 - Rename the patch title and reword the description accordingly.
 - Add the Reported-by/Closes tags for Sashiko and Peng Fan.

 drivers/clk/clk-scmi-oem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index be11d359b4ec..c1ebbdc6bbc5 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -39,12 +39,12 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 	u32 val;
 
 	/*
-	 * extConfigValue[7:0]   - spread percentage (%)
+	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10000);
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
 	if (ss_conf->method != CLK_SPREAD_NO)
 		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
-- 
2.43.0

