Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772199;
	b=HYFx6sMaC3I8B2qg5mivHPSXH0wGtszpAGdLrIv2/ezEW0tT9dXcsthOfJi91n00Kyr5
	 vTWL38l+j6DADg2zBq+k84mwnqhl+FIoHYoqSxga5E/hU/x9ALT68WXpFpTS3zCqa+1k0
	 NtFpIDexF0JfK8wl7MCVomKcMCSp16Z68R6JoNZp4xjGBtXGeZcog1g4cFcItNA7Ic1zN
	 CXJXdDAbfH+FMmzdBFJePIXURrK0+HEJlFThwjDKViKszQg2c46Ie1OtcMapyv6pKuBco
	 bNovWOBEOTym6gUQac6KNdVwDvBfE93ZFRYBBtuV/QrEPiuSb3oeqWUQNShjuAejhQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=V8zB5V+H+ZUetYiedFkcva5usH5N7t+OqGIfczKuWIwQ//QBMczUWzSMck5YwyYTRSjy
	 GhkIpG/mdM1pyd/yLihJ73rDxV0azM8DPHeKmYgiYD75o1MSWxZnJNjGSLnZBN1KrBDk6
	 maErTLDw2jgNMU+F7ZZ5aniFvVQrbyiaGetW9jkN+7sF9YG/rJ6CGaz4PCWjpHRO576o1
	 3ZCBKBCS2oXPIYHysAzMSWQ2yphwmfe6ph0u5TwZUrjfKYrXhMRHpJtsOYu4rMxw5kY/p
	 O4BXyCm5bs/GXebDa/uuP5p2dtNJKYGKFgrrzF5mm3MB0+YB4H2npmfi3DZNHGeCxSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rKtMWX/8";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7E4606A686
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 23:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7E4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKtMWX/8
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2382bf051so155965b3a.3
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 15:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772198; x=1797376998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=rKtMWX/86dxY0I9Cjm9DD8ufSFK4HtKP/Yih4GQCfvwM6s6ywYXK+qhxv05GJsZ0Y7
         V6R6HiIgWWjDjJtwla7BELeLT5IJzVEFh5MFanT/AY2dAPxDOmojR6a53cE7BmG+nzyI
         SL6LizKQw6jSaOmi0zNHc9JvEXkkaH85qkaiGswev6kYF+OefnuTnFKHWS/0hJhKgulm
         pvWB7ClDnAc75dDHNGOPpdsqMDKX74prOeBU/pzmbmD9k8nj1dAtbLg76XwFFJ2K3SQi
         j8G78nH5VMEdBPY7fn9xrCWd4YCOZ5w4Zj3LaScEMH9gxFJZNOHz/U07/pYNNvvzzzrc
         iDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772198; x=1797376998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=kMC3ES4rT+/w2rem9g/sArAVbIilCy7yhOMr6TPHgFF50Y5HU4ExH+xw0fgqeKIBjG
         Zmeq5icE/ws754jqaafjGK8MNZJ7y2oDOP5+JwtkuoZAzqZb8QzCz8jPMRgBZJPdbIn7
         G5VXGIPuRCuU/w8MSiEmJ9SBEpoAF0vwC5ovPLAoz8zSqTubQXMxLhGc6aHB/pR4xhnc
         aXlX2mIF2VisXNQlEtIqPPGYBVBWsYDymk+hkqmBYURgx/ElDcLHT+WUp/hYDH5aHa5B
         h28EO+uUZh6NGH7FZygEBeWwlg0VIBL7sFVx7hWIcrs2AWCrz+SOIwBQUUdK3YLEfI3U
         Y50Q==
X-Forwarded-Encrypted: i=1; AL+hErFIRw3KokME+VxXRvwe6viARrOBezhpgb22DY5WNywr5M3pwuOqKXFRDUtf05VUKVC+AQ867wlZlmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn5ItmAOzvYkhVXiDeP0+IbwN1ZThEq3lP41rX+UyqsKLBbG+l
	4jLn1NyU2TTaWD64X6skVVn8WPtza6P+o8eHJ/7LtZbH+ceRkYp/o3jn
X-Gm-Gg: AZFdTZfKis6oj/Bo9IOIIpCoCo2rwT+RS8ZsqZEGcf2kPGy2ewY0FzXb4iUmLKbUiFP
	/yT7FqVPkqSDE666leqytZERzI12AEUtGK2XGMBvog0/F+2lqII9OHsyXvB5vOOYoSykF1Omr4n
	a0SslWcDTNKDD9Z0YSq/8IfpOmF1vTm7g3annHCCLvclz8u2q76yOwZqCKmHuSaUMKSGTzGQpxr
	PcwZTAz9WWJYyIqfmkce6sv5tUM++f6n3aIMAfHM44vFHwjh15LM8B/nXvToZ22PiPPz5vDTpjI
	9wqM2K+ge5TCUG8PZ9qU16b9sIpGZS4LOO/dbSQGXYA3GwiTsfGgbIm+0aV0fJfxRAjn8avEPo5
	M1fDlxrg1A3H5tmjEW+JVNNNk6j7Rw7gcKEbzAYb++8F2BH8Iiis2LA9dsPTxYkdjRaP2JJy4Hy
	h9MzAwPFxhFKFXf8ixYa7BVuPUT/rbJFSg5b1j/m9yj7kIbYJodnwFRRLjgsz5SoOz+FmbGkSMg
	w1tYrSIVLlOiQs+laQYuQpnRKkt2p7nx9vhP2910l9IgFzCiDIppCptzG0DsGoERYcAjm/CsWAh
	ePMncXbtIYbcbEMYjJ2V0Z7vDlMb4VvAx59NNfhc7S/8KQSKnV7vMGpyU6Nud4HJxN5IsJSFlWe
	OyfRRmwHwKnhoU02KNzNmzNy+1uakjTUMfBEq6myWHqbFArrUhC6pQrEV14728/8bRG+A1Pn7hS
	gdNho=
X-Received: by 2002:a05:6a00:2e86:b0:89d:ec58:ce47 with SMTP id d2e1a72fcca58-8e50088fb48mr1139533b3a.55.1796772198048;
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:17 -0800 (PST)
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
Subject: [PATCH v6 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:05 -0800
Message-ID: <20261208232309.156415-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

ATH79_CLK_END counts the clocks in the dt-bindings header, which means
it has to change whenever a clock is added, but it is not part of the
ABI. Size the clock table from the IDs that the clock code uses
instead, so the define can be dropped from the header.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index d72e4e4dff97..5c366965831e 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,13 +25,15 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-static struct clk *clks[ATH79_CLK_END];
+#define ATH79_CLK_NUM	(ATH79_CLK_MDIO + 1)
+
+static struct clk *clks[ATH79_CLK_NUM];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
 	.clk_num = ARRAY_SIZE(clks),
 };
 
-static const char * const clk_names[ATH79_CLK_END] = {
+static const char * const clk_names[ATH79_CLK_NUM] = {
 	[ATH79_CLK_CPU] = "cpu",
 	[ATH79_CLK_DDR] = "ddr",
 	[ATH79_CLK_AHB] = "ahb",
-- 
2.56.1

