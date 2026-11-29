Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996591;
	b=MvRwQrTT48yKD3x8FDIGUki6sz6jrX1/TQVd8xf1NF1f9x+ngW5byRONaQkEQekmz9nD
	 lPJvsTu5K4lg1yt792M1Xi0tk0p/Yz2O7xuO2qzXL31R1x4lvBbD8BaHO1pbpALaammBS
	 D+sofUXIRVeQxU5qgebn/HzsMYG5/ylc/q9ynv2fp34UKvSIa6whqvwmw8WIN7wmp8TVc
	 03xyfb8heFPPfj4C20SLqZK6sGbmbWGCnQrL7Wp+KPKNwWPui5BvUFgB0JUZqGykmrRYJ
	 RoK8fYZfUgWHq1JiXOixvGeS6BaT8jIHiCqpzhlI4sb3pgXnxGBJ/tbLh54M0TLRwFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
	b=gUT7g6uEvNTazp+SuV1wI4s4c1/9+f121JbIJjYJBH/5y3F+EfxOpomTTdiXxSKqQaPH
	 y/kqV+SJlY/LlSvSF25t6XF5AHugTaN+d/DWXAmO11OGoxIYwkYlDuURxTGxFbme00r+L
	 35vH6NZ+5o0qG4dytPZDdPLtQPyqWJ9Gca9juWiakPBuqgo3KOwnieyo3iUtG2lY71ma+
	 ACNuMwML1B4Z2+9dzz7r13DQZY6+whaokoRC23OhdxMcrxTfZmaz1BunZCZkWZr3L6XoX
	 +loKgedVWyU2W6nwRf/wpMO15/WgOQlPpeO57KJYtSBPFI2DY2uXJP9eayfKXMuImSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WTtcm97o;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9589E606A325
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 23:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9589E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WTtcm97o
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1222769166b.1
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 15:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795996589; x=1796601389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
        b=WTtcm97otgyjhuOPOY6n4jONAC3R2Gp4RvRVtcX3bQK8XlBgifeAY4gCyObz2zWkz8
         XQxQQuuGSeUTEVzaTs7d3gBSI7MQGsbLtHETcfBGUmQjxuXUbgfRN3WusyZjvnDc3KSf
         huSzFuOMdqGgpszYZxpt6x5U9BOsisW6ncnpyBDJzXXI2LsNyT3Fx2o8G4KeORsT6HIL
         Wn3Fw8zpdMNRlAsO85xdEEYQg5SX44RrLAf7jDARYFz8XFvqHQQXFWGxsn+AOIJM4LO3
         6pYowa3cBrrL4Ebo3dSchROZWJSq3uVvz55bQ9oSL9NxZMz33+PdURi+vPN62BYYhb4B
         l91Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996589; x=1796601389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
        b=XDw+9tCIUILLixvzz4XwlDBHuCJ/sgOF74Jf0WOVGVbGhvFZOVkNNNepGXs9g8J3rw
         mfF/35L6uVqJwQZCZ/jbf0FDZsjcwG5gZpRb+qxsS6TAnpBJMEH9f1cT74bKl+fKKsQA
         d8gFRtkdlVyFS7+qSepW1IQiFcmWRlMHAFu5Uv8D/Er2D5/Zd6Qt2Ycz4jykmQ60gFhr
         pXzc11TAVeKp7i0R8FErrW7jI7sj2HCeyui/ChDFydeIrQRO9ucxoWX5IeyOdURwKAmz
         V5jCAXYUoXLsbWg800YZu4Q/W9JZFXCDTEG39LKPYM7FbhrPXYH3lFLvC7cz56mqKTx+
         yIBQ==
X-Forwarded-Encrypted: i=1; AL+hErEm5UKKr8/mG8Hww4OAfwrlqqiYred8SDozusoLuf3GoKZQMsDdLsSX7DSxVasOLe3cVxKBhx3HpR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ymaa1uZAUIa5H1xmmxkS8+fuD762T7rZsLB4x7EyALtlY7rio
	n9T7RXdiA9DjxM3GewgDScdkIOW2Qi6+VBe3p1xZkOoadcjIpE99QqDd55/d0V7UKw==
X-Gm-Gg: AZFdTZdrMXgQNqIJpVKExrQgdwYVErxUnXeTLnnOUz66WbwMM/TQCOBpHLGjwacmLaI
	frCOZa5cM1BVFtB/HgY0VKpnA5S4ZrWy3hNbqSsAJVuLaX7sHVIbqjipc8qRQvoxvSBQEJ2wh4m
	Gm3FCXbj3a29I1qRDx+fgpI3gux6FRbvEj0VAV/RaXwwuO59MWnp/tH53cs5X7RsMRr0wI5/i2/
	5Gy1NAzhyxGK4X6mzu0M8slhUSOjRyzGbry9zAIiyo+bvOzOMCqQ1QwRp3XmWtZyprLTxl+mxN8
	CXlR1FaOqoDhvGQQNpEB0C990owQqlHgR53tkqJ/k0Hy8uVwxSkgooD5DTi2VX4uX1w3qZlngwI
	+UvZAqUyjkzHRpjP6yO43DWvTK+Cn6qnLKwwSRMR2wFpYmWYyYbNiK18RBsWQuACNmbhxOidLww
	5gQ5vJaGExwUGFcUr78lH0hm+V6rWcOSlP5ZREyJFe4gb0Pt6fcKQFh6jgxZ+ZQjkOgI2NtNKT6
	nakobMIjGd8h0ehkn/sWKU5NHyBDZ4jW3Oa6oK0BSEcYA+p+ghDjsTIWjjmIZiJ+LsUp4mrn9dP
	90HXrN2LELbI5xTBeKZr8ruZ1BPKO6D7h9GUAH+9EckV2+Z/ihstOM3WI3wdavDTsWGU6gfIHQ7
	6/T/oqWIrie87i+E2Vdu+mQf0yJFyny3wSSuyNZz9eCu0ywrv9LKiN1f6wsgzQxuT1WgrRcyDVv
	ZW/Y58MhaKqrMlkqvD1gjv9zK/IkX4XbPY/QFWmScE6mPWLO0JaizX5jpml2QJa1ZOGIrDyhf6o
	e/pLysT2p5gjYcLoZLhlwZkbtVaT1fBL6yeK+1UR4ty01SJZKLTqNjFz3yjIZG9YJCd0y9hNPHk
	yxgEWIAKMLlx
X-Received: by 2002:a17:906:d553:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c513a3ab1b7mr2392607466b.3.1795996588949;
        Sun, 29 Nov 2026 15:56:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513a8678cdsm1076983966b.0.2026.11.29.15.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:56:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
	George Moussalem <george.moussalem@outlook.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT] clk: qcom: gcc-ipq5018: assert SYS, RX and TX with the UNIPHY soft reset
Date: Mon, 30 Nov 2026 00:56:26 +0100
Message-ID: <20261129235626.184587-1-julius@bairaktaris.de>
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

From: George Moussalem <george.moussalem@outlook.com>

GCC_UNIPHY_SOFT_RESET is mapped to bit 0 of 0x56104, which is the bit
of GCC_UNIPHY_AHB_ARES. A consumer that asserts the soft reset of the
UNIPHY therefore resets its AHB interface and leaves the SYS, RX and TX
resets alone.

The soft reset is the combination of SYS (bit 1), RX (bit 4) and TX
(bit 5), the same bits that GCC_UNIPHY1_SOFT_RESET uses on IPQ8074 and
IPQ6018 for the UNIPHY at this register offset. Set that bitmask.

Fixes: e3fdbef1bab8 ("clk: qcom: Add Global Clock controller (GCC) driver for IPQ5018")
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
[julius: reworded the commit message, used GENMASK() as gcc-ipq8074 does]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    RFT: a run on an IPQ5018 board whose UNIPHY consumer asserts
    GCC_UNIPHY_SOFT_RESET is welcome. OpenWrt's qualcommax target carries
    this change as a local patch (from George), and its IPQ5018 UNIPHY PCS
    node references this reset; I came across it while moving that target
    to 7.4.
    
    qcom_reset_set_assert() uses .bitmask when it is set and BIT(.bit)
    otherwise, so the entry as it is today toggles bit 0 only, the same bit
    as GCC_UNIPHY_AHB_ARES two lines above.
    
    I used Claude (Anthropic) to help write these patches.

 drivers/clk/qcom/gcc-ipq5018.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-ipq5018.c b/drivers/clk/qcom/gcc-ipq5018.c
index 37ccdc44a8..d081c4d8b4 100644
--- a/drivers/clk/qcom/gcc-ipq5018.c
+++ b/drivers/clk/qcom/gcc-ipq5018.c
@@ -3653,7 +3653,7 @@ static const struct qcom_reset_map gcc_ipq5018_resets[] = {
 	[GCC_UNIPHY_SYS_ARES] = { 0x56104, 1 },
 	[GCC_UNIPHY_RX_ARES] = { 0x56104, 4 },
 	[GCC_UNIPHY_TX_ARES] = { 0x56104, 5 },
-	[GCC_UNIPHY_SOFT_RESET] = {0x56104, 0 },
+	[GCC_UNIPHY_SOFT_RESET] = { .reg = 0x56104, .bitmask = GENMASK(5, 4) | BIT(1) },
 	[GCC_USB0_BCR] = { 0x3e070, 0 },
 	[GCC_USB0_PHY_BCR] = { 0x3e034, 0 },
 	[GCC_WCSS_BCR] = { 0x18000, 0 },

base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
-- 
2.53.0

