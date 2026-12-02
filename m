Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226884;
	b=283+EFDfBhhiVI4lLS9OHKI0yizYcItSfhiikVE0tfFdxSlIfvvPR4kJvTwXXDImY6f+
	 RNS22GvHEgRxGet83uRVkdO3fX+ExaDpFJekiXsC5XUcEtZuajy8R5bQIBH6LSKIIU7s3
	 6zVHqlCeXQ2vh3jLe8MRyHz090v2qidL8pTGN1SJoiWfzN76ksbb7DfuLd0KXc0Bv1OJr
	 YnUBnQVSX0fD4a+HXYOw5GZtDz1snZ4cb76PZw1UzglYDK0HnysaIk+5fTo3MUZ79DbKe
	 oDCfcRKAlzOXKOAai9pryxUw3GBmenp/B34WjBJgPq8xcAPJt+oFGLrFu32hiJlCT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
	b=EPBmFLEdZ+HFK7jZGbqMXpoxQ501fLNPCDf0zX4mRB+55iiOHdwOEvwU4Eq8SEyAYpii
	 nbfzRimoLxekl631XwyKikzvQxiOUGOjXlwnODnGSI0IuHNCslmntvHXx6YUBqsW649fn
	 dMZfOwrBhy02W0BlX9LH1McnPJIqnJyJHgRhOXNb3rzW6huJ+SVUP8cWmrHUAidZ+IcTY
	 rjibk1saPX83nusFNX34QVEqNER6/mmpsM4t37VGO5MtLa5FbgmQptQ4gzN3fsV2HWSpd
	 JCIHFMrgKkXy30SXJQZYPOw6OUw0YvbUL5wYpXlu8gOLZheVLg8jRghzHf7bRPqDmGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XKIhrUuW;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C3D606A680
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 15:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C3D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XKIhrUuW
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so7701598f8f.3
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226882; x=1796831682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=XKIhrUuWZSxFfZYu3JtHCykFrj9ncVfTweDOMoesJsMO8ONJu4wvyr7pImmml3ZO6E
         3jPpCwwn+kkpc2lVh+DS0/9loiG01rBgBL33JwlEMa3+ewuT8Svq1GZWArTTZmpeeThY
         4xp7TxBHU4HWnd5kJtrdAntQgC/Ujw6LxXLbc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226882; x=1796831682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=umSplIZ9FrqNawR05e0a6uacTa0YzK+zlyazE2DFh+TMaO5ReZfQHAO/qqJG1n2MXV
         uzTPd7qqX9Ox+H+PbEHYGHsyLX+VMN9PMlMAHRjdURHGKJKl0YYqEGdJUyeDjq5Pdsli
         u9hRSccuTpw5nP0HOd269r3m8Fv0KPcR7KMU+BJsdQ/4tqoomqV+RnOEhclQwYxY618l
         RSp0nc1026Hm/jB9vlW5qpV1nPTx0DC8g1RHR4aHu+qqU2nwQSYg2i4Mu0At1n+ttC1o
         P1m0an8XAwpv9eDXvSPu5lj+fYg3eV/wsO4ltU+MJXZisz+46LWtQhhyUhk51Mp88YNv
         Rtug==
X-Forwarded-Encrypted: i=1; AL+hErHP4KShhW8/+W6lGT88f55llhjGdR3Akz6/9ZxXDuVLYqoPUOmA44xKvbH/HOpoy+RTQh9u7yOR1Cc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zSEdOUB/israI93BCzLfX6qhepqXBfgV85lKDHvAxW/UIMrLn
	V6yJUtzuPut1p/s3QRjsCPehYT+4unA9SxwNaCBONKleqEFdBp2F0tZIUboExcjk72w=
X-Gm-Gg: AZFdTZfgj3MkvJ4V+HkwdCia44XRKtM+YLQFTN6nmnuUArNBawAdbkhVHFFGt53B0EN
	gOKw7g2v5rfYvX02273SUUrHnq0aam2Wav4V/xQ3e344g8qFJjDM4YVCR6WoHY0Aqc4Y8o5XyZ2
	DcDthAf+fu6Z9OdUsGnV3cje4dZ1v7PLKNlKK13tzLzMC2bPc/HCNwhJLsSmHmQAt1WyMqfdu3/
	4uclBEj2lHyhZiOD4gnmEENrW6yUUmsVsi4sJ1n/OMsEMb+HAT7X4P6SPOWNIHBrKVO7L9yJQGP
	Jn37U/x7CmVFp3mLfp9gMFui1djErWEDPekWwcRzxZwz0OI+yIqA4xLfEoPgAjCGURmMUuv2z/H
	EbTEcChrhpmqp7DCGwA/fuoiWLD54eOla0DXh6/1p+GkP1zQnKdXQQhM91pR2dEi7pDX5gfSdZd
	lToTtS/xmfQgIoBbuIOcy64irUAibSQKdFs8qH/BVFMgB5FPSgEzD8wjlEQ6NYhE1zocxbp3keO
	fHDBtoaDfZl3420vrjI6kjTbEHrTV74zhg8OYg049QG+shXirDJ+DLO17bYTYvwiZfCijQsHQZr
	r1HwH9OWFQ6fiMVVrrblpI6Kr7yxIz/elnfa+G3B1tTzZ/x1lbz/9rgL+vxGmj+zAUEWW24EeUv
	tpPXAK2hWWKRj+XIeR9lJ
X-Received: by 2002:adf:e197:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4abb3678774mr70293307f8f.12.1796226882042;
        Wed, 02 Dec 2026 07:54:42 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:41 -0800 (PST)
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
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 2/2] clk: scmi: reject SSC configuration out of the OEM field range
Date: Wed,  2 Dec 2026 16:54:27 +0100
Message-ID: <20261202155430.918884-3-dario.binacchi@amarulasolutions.com>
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

The i.MX SCMI OEM extension stores the spread in an 8-bit field, in
tenths of a percent, and the modulation frequency in a 16-bit field.

FIELD_PREP() silently truncates values that do not fit in the target
field. Moreover, the conversion from permyriad to tenths of a percent
turns values below 10 permyriad into zero, which is then passed to the
firmware as no spread at all.

Reject these cases with a warning instead of silently programming a
configuration different from the requested one.

A request with no spread method disables SSC, so send a zeroed
configuration to the firmware in that case, without checking the
spread and the modulation frequency, which are meaningless then.

Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

(no changes since v14)

Changes in v14:
 - Send a zeroed configuration when no spread method is requested,
   instead of rejecting it, so that SSC can still be disabled.

Changes in v13:
 - New patch

 drivers/clk/clk-scmi-oem.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index c1ebbdc6bbc5..29acd2923fd6 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -35,19 +35,38 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 				 const struct clk_spread_spectrum *ss_conf)
 {
 	struct scmi_clk *clk = to_scmi_clk(hw);
+	u32 spread_pm = ss_conf->spread_bp / 10;
 	int ret;
 	u32 val;
 
+	if (ss_conf->method == CLK_SPREAD_NO) {
+		val = 0;
+		goto oem_set;
+	}
+
 	/*
 	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
+	if (!spread_pm || spread_pm > FIELD_MAX(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK)) {
+		dev_warn(clk->dev, "%s: spread (%u permyriad) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->spread_bp);
+		return -EINVAL;
+	}
+
+	if (ss_conf->modfreq_hz > FIELD_MAX(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK)) {
+		dev_warn(clk->dev, "%s: modulation frequency (%u Hz) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->modfreq_hz);
+		return -EINVAL;
+	}
+
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, spread_pm);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
-	if (ss_conf->method != CLK_SPREAD_NO)
-		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+	val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+
+oem_set:
 	ret = scmi_proto_clk_ops->config_oem_set(clk->ph, clk->id,
 						 SCMI_CLOCK_CFG_IMX_SSC,
 						 val, false);
-- 
2.43.0

