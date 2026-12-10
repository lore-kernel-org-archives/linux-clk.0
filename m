Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933834;
	b=dx2JarmJQrm958xv7JOMxD6tjdbnNyd2atX3PSXM6e61xKyFpjd8nzucB9cnn0jXt7vd
	 pRCalG3f8RqawlYkl38Sw68N5deagmZO9or22fLhxbQSbcDNHXlgKbWw7bcsjTA1CY6IU
	 fus70KqKZ/3vWbu3ZoLSoxQDBodn/9md02/A3qNI4NhfkLBCtn0oc7hGlgjsXm/JkpCId
	 m2XkZWYsBCVMkxBx7lQkjmib7YR5jXsGpA0YPUMo6M+9+oxTvoffBdex0eleZOX8rlF5R
	 8iKO4D809vHMwdimOhuk9q023eCqRsilG5YYGuTs312DmMI7Hj+2H0Admo4xMV7pSlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=1sdlDMmbvqiX1330CtoQgLTby11YhVrRd6GX63Kk2hiCSluYsBmjgX+nAbPApgMwx5Bx
	 iOpDpE71oqpgpO57gsGPn28sZW0NsFCWbi3xfmpEnYpiIGMDmJ/Yo0JylhUonc4RjoL42
	 cabY13hESMmNsrvdciP1uYaaijSW+XiHqlHfxpHe3hBOkjYukwiYDJ31CmIvZmbkChnfu
	 yaWJS10/hP8SDloFc/zcbt669yx6eiSOmKjE4MCHkg1JjVgqeeuSLpjShgGRBXEplv72O
	 yUiW3l5rA3zIEXJ4Om1HLjDhlamQ0igTdxd4yWH7Txk7uCq9LMrysaAk22iTrpAkA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199E5606A33A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 20:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199E5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso511890c88.1
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933833; x=1797538633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=DurqvLNVrcHzjg8gCXbjeZn6w6jgyrml9YtYs/BLMUklLdDRn7CmG1bcP2+Nx1rlNT
         pyK075Fd/DZFIS6Z5PTTNEue9lq0qDSIzM0xQr6Qv3Z+JQTTg0Qigf5BTArCSoYje9Pc
         OGaanLCs/dwYZL0fzqMJ163ng6QDGE7yeEZtb16fH2eOAClBfDvU+Yjhf/VfLrNIwew7
         l9W1oBrXs8sd2UQ8jiK2p3BOHBymB9h1V4MMj14PrTgJRvWek5RzJFhl6DZnrNUpF6ja
         7tTpNUlwfX5bQOTRGI/6XbnO/LJWkW23M+tqW2Td3mCHU6ogzc/7QgVFJtLuSk8Y9YUn
         69LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933833; x=1797538633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=itAWXvi3tpiCGLovzDC64qHDzUyQp0cZm0/2i+Fa0/19BteO0kHdlFuCrUF+bxYYn6
         xLdZqo3KHKmouPx/UThRT36w3+TvAbHYqHHSKCaFJMTEMtANQYG1whu374FAyN9SW/mO
         3yq9ODpTl5gkNfIn6gZLiAqcbJ9s+q5xREk6Ri2u8KDx4oz4/SOOD8+paK8n5g2gl5+T
         x7Q7QJ8Gd81Zknx5qGHb8pN3eoc41bEHBsCGPw91qXREo6babx5niGIuysU5we5AGZhs
         rBj8zL0LieQEnua9wgjT8HDw/HLlZyBxl5p9OL8KbBiHrmS3Ce432qNrK59uGuiz/OaK
         abzg==
X-Forwarded-Encrypted: i=1; AL+hErHAYrQVuegfJOGZ9sJkpwOMFShdC+N7JlOFaRzxmiFMOLM2xoLsS62quFHe3ejLy+l22Z9SrToHQFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S/UDbTh4vJr2KWkMnKcz5cd1UOKhHrXl4y87fg7L9q7jdPcro
	sfauQsdnwQOyNAVnBSGdS0sbtkLDSO8FCI3Q2bIX/y+ctTwyZNPfzchp
X-Gm-Gg: AZFdTZeihu6O4UxP2GuGxPlahrn5ZKiFIn/gOOIoTrcpm4DuRVXzG3zNY3BRSthbQ8k
	D0AlvKUQcSyeC0Uk2zrd9WJj40z4pyFicLWh0x3FiADv6sNqlREaqRBDDSsQ5rzBpJrfXLkihDe
	5GpQr585ZMWAKKV070S97ExIBmy9Fqk6HWvbPCFFMazXPOGWzqZNeyPGxmfgTobF5QTOQ6xCMDI
	8Sruo37NBjuJDNudIK4VGjhwwdf80TgCs1ctyUtE+7N9E2RdA41EcxnUxT0yJvSRexalRmRBek3
	W7JYobwVWkvcbkClm4/s9QHTJruIwPRb7p7kL/RhCVI1ux3zOhhSq5M4TaVU/BRnLsHvOWE/tP2
	BBqYZrt+V885H0O0WxvIhVSSUHsjiS8buJQcoTzrzgFGQbJqo+lElM6scjBlRHo9CPxZ3lUXkm+
	4Qfe0IWPUMC//o6C4XvK+ry5362fpaCBtWq21STtbdWcQdIvlIb/A0QdjlHUlkByBXHCeepGQso
	fDpWxmzeQVFiCyG8337NCyLCtfqRhoNQolfpvZ4NQb07GaOFKA9LxuBCH/PgDWrs2gbjlGhAklj
	2WLxPljvqLcO1QCjNbJzzsn4F5dd5MlpPRrOr9f4NMwhZpzaTjAH/yMFn6A79KiAk6M3br4rRVQ
	NOF7u1Fd82be9vtoyuJKYZSX4oIwRQ71eDcvgyd1UM40nwDQOUySzIUU7m0XQb7xLa2xm5euThS
	4MuQI=
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr597555c88.1.1796933833107;
        Thu, 10 Dec 2026 12:17:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:12 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v7 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Thu, 10 Dec 2026 12:16:42 -0800
Message-ID: <20261210201648.76083-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

qca956x_clocks_init() enables the MIPS timer interrupt in the misc
interrupt controller, which QCA956x needs before the clocks are set
up, or there are no jiffies. That has nothing to do with the clocks,
and it ties the clock code to ath79_reset_base.

Do it in plat_time_init() right before of_clk_init() instead, which
runs the clock setup. The order is the same. TP9343 boards use the
QCA956x PLL and took this path too, so check for both.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 10 ----------
 arch/mips/ath79/setup.c | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index 1ae8b21ef04d..dfea050bfa6a 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -538,16 +538,6 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	u32 cpu_pll, ddr_pll;
 	u32 bootstrap;
 
-	/*
-	 * QCA956x timer init workaround has to be applied right before setting
-	 * up the clock. Else, there will be no jiffies
-	 */
-	u32 misc;
-
-	misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
-	misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
-	ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
-
 	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
 	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
 		ref_rate = 40 * 1000 * 1000;
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index 4e18cdcf65a0..d9e1cc77ad04 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -241,6 +241,19 @@ void __init plat_time_init(void)
 	struct clk *clk;
 	unsigned long cpu_clk_rate;
 
+	/*
+	 * QCA956x needs the MIPS timer interrupt enabled in the misc
+	 * interrupt controller before the clocks are set up, or there are
+	 * no jiffies.
+	 */
+	if (soc_is_qca956x() || soc_is_tp9343()) {
+		u32 misc;
+
+		misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
+		misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
+		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
+	}
+
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

