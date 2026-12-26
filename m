Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290501;
	b=yD3B0DQTtBwIEKCoKFFRbqHGdpG8sS2gurakJx6RTkvwywGhU2zkVnsBgRRFz/KLfaHv
	 8qGGu0Aeab1MzhuTX3xBkdoRJyCWa/6MV9hB1GpqavgVM6CqTZxe0NKbbHRDzIDBTukxC
	 n1XCA1NDCN9AdTY57QeXZ1gDlOZCHSn0FnL00ChHC8Z699GQNdCcfSkoU0+coUl3fw84Z
	 lrLvnoaFQpw8CwwJLlqZyRrN4ZLpk0CQvQIWG6l35g7AYneZY9MGgPCHaZbWqho6rttvb
	 8aX27Z5AmDLAHS7o+NELYVLbxg9M3JZvNdf6rghPVvcXzkKh4adGlO+qXfzy1lJTDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47i7EgDlBU9bUZdtrfxT4LjPRusYPmVWIbYbts16rbY=;
	b=fPQ7QixL2CgHV+qYl8wGU8dXyk0+qdGFb4ygFsxJJAZ6QpJCz1Lo0kx+WootMTemuDUM
	 y1eqhwG4zEg25vyNExvGyY5h+blbwCzfh3jDPf1R5YtLiaw1wnSQqQPEJ9ub8u5ktTidv
	 +5xHOsv1Dqepz6gKmK9gxM+63XsiSY52IOKTZNZ1xevfkdGY+ZY5LE5wY4+iJ5GnLkSRK
	 b36JUI9tll4oDNbVpb61swiNbzDPdvt2Aifix6ZcJn0qJ5yKVNCQG8olwoBmkmcqJcEFL
	 l6W3W09ayizSyZvFsTQ9C0lnbdsM186eQhakFSzLE34bJgFJ6lwEE/2KfTN4d2qxM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HMsCY2nH;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E16B606A320
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 13:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E16B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HMsCY2nH
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b0803169eso414447885a.3
        for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 05:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290499; x=1798895299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=47i7EgDlBU9bUZdtrfxT4LjPRusYPmVWIbYbts16rbY=;
        b=HMsCY2nHqmN5N2FFyyROotqINIi+lkSvvo9+0I4dcrWjiBzUfomruUBUJg8R5fJNsq
         IMZiY1eI0VHW6TcX1P9MKts7ELo5F79K9rNcy+vrCVuWFtsymN0aS2WCb+aPMiC8pplz
         wJ03MCuxALrLFRdqYUEZ44kVxY7V3mRf56UPDhe+DJfECKLKK3tWofttcIIUwxSXsHfi
         3JDAQVNLxMKwuhfpoHoGyzUvKtQgEYRVxGB766e1N4Vs3F2V//Q4irG1zJBiWu5bHqwN
         vVO3jgu4MwcXysgbnBsJwWmmHaPSVRrQ36E10Xk8QuRS9E9VVGHFhSNs+AZj9ttdVdj5
         XXzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290499; x=1798895299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47i7EgDlBU9bUZdtrfxT4LjPRusYPmVWIbYbts16rbY=;
        b=kocB2aFc2KYc6qY6VMWYKxYy3sQV4RH+rvtsCzRtc4mliLhuWynY301MX1qcpcJlTd
         n+NfKccvuk/o9iJCU9dYVCJGNsf1nkFk7nnMoCbyt5xw1hcXzSSB0H+Ylt20hUYBRpJT
         ziluMfyg2Gytxp7pTwrJDTNmsyhP5ABlwcpfa6h7PyAnHXc3X9s2E10lsiiQp1kbQVwG
         9qqE62qjtt9SCgU4LXT/dv+QeeNqzRcGIiG0kn0883z0HyDUt93gOHGJNcAA+72znv7Z
         qpEiPaP1Nv33OQ/kF+etSGuKJ7w7VBOLaBJ2rjxpEaL7mEIzwXY1RpD+tnoDlNK4ax2e
         oMXA==
X-Forwarded-Encrypted: i=1; AL+hErF8pwrS35CzYasufdAvrap9+7TWKo9FXwQag+gxDjvmjfrU/Fh2NZXT+tohidJOHXKS4TdozrLMXew=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2clRar36SJit72wARPmr+cZWJnsVbjoRaHxTnkDcLV488oqp9
	Tb1TWgLgu+qLkXQtNJ3hLUjwPI2+vAfTE/kP5BZL47cDZubvp8byHrIONM5pTsEVGlY=
X-Gm-Gg: AZFdTZfgwcHH0RcCIb4FPJsD842TSfpGj0j7ZePIj5H+WDyj6eT3EWfLXKZLmO77yL6
	M1h6cOnboa+Fzm449VIKvl12D0a0D8ch3iS4P3MpebL+N0pgBkszqMN2xgbNwS6yY4YZsh0DFqA
	4c3AFro6dAxrzV0t/JnTw+8uy8qiCN5t6uSoV8f0jni7wj7CxEycZtqwi6/l+QnSB8dyDpyQ9rq
	Ih1pbUyatrBL8VGcPOj+fwD3NnHr/4PbH50B5AWy51VcvOaQknMsW4PActxVRI4KG03JLxx6G5B
	ri1R5lrnRZhc1eOxO8f5QuY1JwnyV/1l4b9E1fwQ2b0r0O2KRYfwSNaC3eQELf69skNMAeN/AMf
	BpHviKensQNrxGnLMEBfBvsYmdGzsYkJBCEGsm28jtAuqS0ghsKq1p9k1pIipWzD1RNKWEFkt+l
	ze5SpT2kv6fWli2mB2zG+g4TI6PzJ86DfXnnVAChMYz8IjuBjUvxy6XdlPqewdgTPQ99UOetTwe
	4TIuuQ2XydzFHKajmxxsgOHoDFoULntnH3A/XRQv0yjdzUwIzECqH1EKBMqb7znqYAJdV7vfO8e
	yRbyVawhHk/i9JvD7DixxZtjvFE=
X-Received: by 2002:a05:620a:450e:b0:95c:5f1f:88bd with SMTP id af79cd13be357-95c5f1f89fbmr979355885a.77.1798290499415;
        Sat, 26 Dec 2026 05:08:19 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4ca31sm1699949185a.15.2026.12.26.05.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:19 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: qcom: clk-ref: register clockless regmap with syscon
Date: Sat, 26 Dec 2026 08:08:09 -0500
Message-ID: <20261226130809.25524-1-lnicoara@thinkoid.org>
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

Qualcomm TCSR clock-controller nodes such as x1e80100 and glymur carry
both their clock-controller compatible and "syscon", alongside
clocks = <&rpmhcc RPMH_CXO_CLK> as the parent clock input for the TCSR
reference clocks.

When a consumer looks up the TCSR node via syscon (for example
phy-qcom-qmp-pcie reading qcom,4ln-config-sel on x1e80100),
of_syscon_register() treats clocks[0] as an MMIO bus clock and calls
of_clk_get(np, 0) followed by regmap_mmio_attach_clk(), which calls
clk_prepare() on bi_tcxo once at boot and never unprepares it. Because
clk-rpmh votes xo.lvl in both the wake and sleep sets from .prepare(),
that permanent prepare count pins xo.lvl at 0x3 across system suspend
and blocks CX/AOSS power collapse.

Register qcom_clk_ref_probe()'s clockless MMIO regmap via
of_syscon_register_regmap() when the node is compatible with "syscon",
after qcom_clk_ref_register() completes (so deferred regulator probes do
not leave a stale regmap registered) and before publishing the clock
provider. Also expand tcsrcc-glymur's max_register to cover its 0x21000
TCSR window so glymur's qcom,link-mode lookup at 0x5000 stays in range.

Fixes: 22c70e573200 ("clk: qcom: Add generic clkref_en support")
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Tested on Dell XPS 13 9345 (X1E-80-100) on v7.4-rc5 (rebased onto
qcom/for-next after bd5d4cb7ebee): bi_tcxo boot counts dropped from
en=12/pr=13 (with a permanent "clock-controller@1fc0000" consumer) to
en=12/pr=12, and rpmh_flush during suspend dropped xo.lvl (0x300e0)
from s:0x3 w:0x3 to s:0x0 w:0x0. Combined with ps883x xo_clk gating,
fw_devlink sync_state completion, and USB host wakeup disabled,
lid-closed deep-suspend drain dropped from 1.24 W to 0.78 W (-0.46 W
combined delta; per-patch share was not isolated separately).

base-commit: fe13a9e3e62e (qcom/for-next)

diff --git a/drivers/clk/qcom/clk-ref.c b/drivers/clk/qcom/clk-ref.c
--- a/drivers/clk/qcom/clk-ref.c
+++ b/drivers/clk/qcom/clk-ref.c
@@ -8,6 +8,8 @@
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/export.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
@@ -189,6 +191,13 @@
 		if (ret)
 			return ret;
 	}
+
+	if (IS_ENABLED(CONFIG_MFD_SYSCON) &&
+	    of_device_is_compatible(dev->of_node, "syscon")) {
+		ret = of_syscon_register_regmap(dev->of_node, regmap);
+		if (ret)
+			return ret;
+	}
 
 	return devm_of_clk_add_hw_provider(dev, qcom_clk_ref_provider_get, provider);
 }
diff --git a/drivers/clk/qcom/tcsrcc-glymur.c b/drivers/clk/qcom/tcsrcc-glymur.c
--- a/drivers/clk/qcom/tcsrcc-glymur.c
+++ b/drivers/clk/qcom/tcsrcc-glymur.c
@@ -102,7 +102,7 @@
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
-	.max_register = 0x94,
+	.max_register = 0x20ffc,
 	.fast_io = true,
 };
 
-- 
2.56.1
