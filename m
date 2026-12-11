Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997526;
	b=e75k0qPmtDdzdsXVyxukd26iyaL5piCRaWxA01x79Y6knvvWW80P2HUpJ4cGQF4LaagT
	 RBweIqO4Uf1VKDlZSdnkdataTWnMjs/HUVcXwp2kdfPEHLnM2x4okA47nD/lrZndvmjPd
	 26WIFTgkyy7OYSZXg3PjKdNh5+GN2v1zhnfI5I2a15egGYtNPeBcWXWGkrnwCEE5gDJif
	 F6IGbm8LK7kgU3HsaOr36n37Cgh3LdH+V1ZYYY9R2SykNR8BEVzuB3HkuRFHkkZUX5own
	 mcB7dSc0i30xN1tBxCrHF0z+pbwwjGvZyPFqJNOtvvQJAZEb/feOwqJ4Dj2XM0et4nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
	b=TO53atyPo7lupxRJbUK0/QmVwoJ9OIYWpkI3EiWyxVvZ/miMm7JI7dq0sfs9PRCbXSnP
	 s9m86mAEF2d3tzf0NuRXxyXkuHl7NOFD89wlcrVG1r0u5yXwsbKAsjlED5v8tTXybT7yu
	 zOfAfXhdPh+2RdA7y9/IFrdq2lLnogGBBcdmdK+uNqIZQ4RVMA5/9qKzaKzIYrsSTHCNi
	 bBvuKFfuJio0TEaGi0Doa26nL+nJOOEO1IqbJogDfKsA7ZNS9QF3kgW+Mvybj+doic9Si
	 QWpW379dHH8SWjx43YhysBhcfqt3eKpaEnPysnICvRh4YzGdZKpvtOt6lHrf/p79fIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qebl01vX;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8D1606A327
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qebl01vX
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso6280745e9.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997524; x=1797602324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=qebl01vXrZY9SnaeNN4Ql98StOm22n3zpkQK4UOcmna6Cahsp9Fvq+2c6TmRxR/Gpf
         6nH8HgPjtQWaD64AmX2W3YfpfvPzCVNcT46NiAV2tXEtZgLd0hUUxkZfhnTItKdaTs0J
         pbY9aWKg89dUZpA/PAIJ2KaBfipdNLbv0l8GlDtJFEFFjKoK/0fV7AVDAsEQUdwedY27
         hbZwe3uad1rxfK5lBhysOh1/1SY6+B5u6rmuLRFHMSMUxSjjYrGlqwdULAGv5svoDfhc
         n5NsKw8MCjDgW53HTNgC2RWXS3iJsxNyrPJsSuoQAZgu9wgF2mo+SqQbIbUE3ykIBnJ4
         DXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997524; x=1797602324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=0maCirIGBoAZAi4tGk/xtOxAxi8JNaC0aXP+/dfiK3iZZ5hjVO9ISdPqp7AH35zgE0
         ub0VvKauM0MKa+ra0HYQHcBn3UPojaHAM5yRqHqOOnUhyWsaGb1HsmGEJm95r0WbExQB
         KWcj38lDvcGKiSsRcVMqEX5g453Hor/oZiPDPwDBFmzIZcXHaAaXREP2HuX3+gfHLgdl
         ynHamCBO+uJgZnR2OclRLq6vKJvtUm80DQKNY315QEeqYiRMN5Sj0NnPtyrJNEOfv5J2
         Q4FvBOUSC+ZXH600DqJf+xdD5zVQV62ZDHJEGCm4fceef+Q4dQJ9RV5VkFtO7FWuXuHu
         LrZw==
X-Forwarded-Encrypted: i=1; AL+hErE8LTIUf2TCO/TRFI8mEFcJcrbNkzHT/zHkh3gui9zMScWtmJYOfpKe8e3y/xBOXqs6f/TgPJBfc6g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jRHAB0ZQrwG6XVXTRchc3yKVZZwg/AdrRjgvqCMzW/64lEVjW
	aLYpeKOGApmE77qa4WZtkar7d4p4iFLVbOf+lcOf4MYUxv/hMXgSrfUU
X-Gm-Gg: AZFdTZcyl6mZd6/f2pBkVX1f5Sma/+0MWShjbzFDPhi4j3pgtnZWkQhrToeI/EzjS8F
	6VLj2JDjST1lNenM8IkO0tvCVKGb7l/gaDw+p1jH1hVQnFpmei5HLu1tzFjr0wknI6mWfWkrAKU
	UrdnpUfET7KDZSH9IXmZnJjGdle2uGb677Rhzx1uZ/sn2Wn+4cpWP1I0neSAZOK0cnwnqGMrxMn
	uy76frEtqRFql9iDX0V9aJtxChCUGZ+vrEUC+fvjv0ZFIVy4CNpx3SGJE7IbXIDqHgafWGSwwVy
	cLEtVcXRQaka0HW2dgCgbhKOs1QzyCw1vR4O5bxSqc+12vKpVOPojMoryBvf9/vc/MvaoPDE3U1
	rmpt2FvGWXzeXaHvlwh8I8ePq0JQDSvRfVL5VSxDxPEF1OOPAc7aRtcb4EN4v70nSY3gTPI+jae
	TvLR9ELSxSCEjvDK7uVGs+XLoT4mGH0tefjwEUy92mhYeD1mIzq/YDFYhHPw7bQtMWoFDl1U+4K
	g2uSHujjhclDo0j7xPrCce+Y+U3sVifGmCgkjb/qn0DxVIaHSFskMq+HGHxpIo1bfsx4EZHgD4r
	HfljdimVZr/YnMp3TnpHs1l2CEFQBw4VjwgZ+SbAtmBI06wmvLM=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr53452105e9.32.1796997524307;
        Fri, 11 Dec 2026 05:58:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:43 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 2/9] ARM: dts: sigmastar: breadbee: Correct regulator names
Date: Fri, 11 Dec 2026 14:58:30 +0100
Message-ID: <20261211135837.1216279-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The regulator names had a "@<n>" in them so the dt validation
stuff wanted a reg property. Fix the names to match what the regulator
is for and remove the "@<n>" bit.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 507ff2fba8372..99f5a5603dc7d 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -7,7 +7,7 @@
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-	vcc_core: fixedregulator@0 {
+	vcc_core: regulator-core {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_core";
 		regulator-min-microvolt = <1000000>;
@@ -15,7 +15,7 @@ vcc_core: fixedregulator@0 {
 		regulator-boot-on;
 	};
 
-	vcc_dram: fixedregulator@1 {
+	vcc_dram: regulator-dram {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_dram";
 		regulator-min-microvolt = <1800000>;
@@ -23,7 +23,7 @@ vcc_dram: fixedregulator@1 {
 		regulator-boot-on;
 	};
 
-	vcc_io: fixedregulator@2 {
+	vcc_io: regulator-io {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_io";
 		regulator-min-microvolt = <3300000>;
-- 
2.53.0

