Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933839;
	b=tMlSfeyVF37hmLZhViDf5llqVB2qbVoHZNtPptxxK36YGr6adv7jq8eByJyvrkm6+xUx
	 MfGWn/Wg3EaEEEdCq4oOKzaFA3PgXEJ1PdBWGxxLQML2crhG5OxqSiUmph5F3/bCgXVxW
	 n38001Lx0TVKbkGouoKYeQXNeh59yuLpNvhV9oPdVXF1l3CYmwg/She6tOCOOCjfHz91v
	 1uM4bFrqZr+1k3biCvqZv3J32V51VnCeNgKPxzan+gUXKSUG6H7X/73CL9iZO7fhqfHVu
	 dbQkc4WuefwBBKkz/rPsNZux2e6c1m3qJ/zHYiAW9elMcTgXkYtmbQlh/laenZLDUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=UHpw9y8/y+/DpccQfgivxtdLQRMQe7Rqp11xbl18ybYKIF9whDDdrg5KtbEgteag4M+R
	 siVaxCX3yUKmTR8xWLyL/tvaSsKknJZVASHrdryS3ezHZ3GvbfzAFVH1AKdrhBo8OK1lI
	 zHDq6Kvyzr+JCjeZ3WR0GcFQOxXSMV5WauZMF57Ep8pXHzAGt+SvGWjlmyJcLz/4tqBwj
	 nUcBbKgCSdVW6tLacLPXF/R1v/ibNrEaep6p8Ra6bBYXdAP21QzfXcnVn70rGRu7lqRwt
	 biUapjd8SxdDft3gS/9cZX4JvSpWVSeLHnlpCj5rMsSUNXMEnKM36Y4ZzZa9+uentvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB982606A33B
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 20:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB982606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso371703c88.0
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933838; x=1797538638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=WdDL53pTEOrxjMH50I+kFnpQhGcsxKT4ZpEseK73NSaBd5bg1dN8FJeiyaxvTgQ54n
         KsLAVjmPbohaw1v3J4itDuezHQUvogOkVwg33upkd/sxxsyurCVlT3fZ8l+VxO3C0I6b
         NuJus3I3voISf92/q4A3iWkWgMGVn3HiqE2Zr/mB8Nc2b3MZb+UXk4YcRW4LdF/q7mJk
         m629E7FcA/VRbV4hR3NH6ebBvC9NBYoGboo/HSGS4LzdKqAdQMAQlPY7yx1BJ4l1DiQY
         6WtuBkuzf2Lju2lf9AXvE0QSI4Y8M0mh40upyXWOhfj6x7/rgz/HIoNZr0KBpFts08Id
         ZP6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933838; x=1797538638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=lUXKR2DkK4qz8t5NITADRiS9bOTwO0OVYGxwah8cVogv6T5U1anZj7KDOtux1/fe92
         +9DFTP4CUVNK+itpN/bDDpTEjjJ1O/O8oCYOXf0KoZcL+P6eLKUQJ3VDjntfDGOOsOQs
         d+jSlVBlC08SOjoA1EgInkkckOYDW6+vhyzszZYxIFUIN073FOwnt10FIfNzEjVzx9cO
         k9Fc8qpMssSG42aAXvKaFMIazVGtbiiuCHXzG1IRXeEI7r22/JNWQehuNCz5yQ41MWdw
         IxHo8tfVgr6l0TCArwxhpUU92BLx9Q8CjGiyCXLCVV9FNc+n7yHtb+2XjOsX6HzNv4ap
         E/RA==
X-Forwarded-Encrypted: i=1; AL+hErHA5IG0oqpjz8fsMjQjd4bdigYf//bWzH6J0m0aIWNFUvp7xr6n4GeEeKHLHWH/1FzFgLdaDqzlVIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8XTatuh+vMNaua9ljB5XJHRxqJ6XFmd/l9U3tY3Xx6Kt8E7FW
	NsjLGCOd9Qj9VdIg2LSV82eQ6YMA/pR4q8goMSROTwJZJRy3koRPCKPZ
X-Gm-Gg: AZFdTZeMfQFA6FiLOtH3H1q0n82DNyjt4LW8ASgWsU1fJLUJXX190kC5G1gaTA1XuSH
	+VpNW/7olAjn7J0Z1ZPnMmwm2exBX9Yt4sMR0egYJMw88nbY3DxzqSWzrcqyPjyZ7wHUmlXHahK
	ocCf8Iwv6ub3PKFSyCd3ZHkWKJiuML3ic+ORkPIwneiEkO+TE9gGt2zitUIz159tipU82uxl5Wd
	r5BQQvZfvBOmVshwTxdNN5SxMPKdb1aM2kg2KqgV9nnpm8n3/4TUd++X8szFpKUO9nCuu9/o14G
	3WTxw9eay14CQvziChME9TZ3Od8eVFZfB49uKNSWmEqJ5gR+p5P1TwtaWrCBckaEy8qMceLVoOQ
	tNLfkS+ic/GV6Ral09OiTNJxibhUQk8noJknna48ZwYfnETv8X+YocRIDsFCmua7yQg0UiAsof4
	0bqvwIq8oKeJkFfFqjcAxovhp3yrPtonw7h5LyM15r1QShU0uvO7otpO0Ew1+E43qOf6IVYZZRY
	qQTz74lMieqrf9ftJ0Biz3qXIt+lhDGuiS6TYrnaNegtW7Wik0EtPxelSb5UM4s/MhkXpz3s3TE
	/gEPw08+wnV8jLivSfRGsfN49UFsqveElBClEyLZERh2KDu7ofq3NjE5HCwpEc9ZTD58lPjQqWo
	wAax7tOEFxLv+zo9SwHjfyRRY54FjaZA4Hgk2Z7JUGpdVMWb098rmsKYIDm+g6oOutlMW8qID+w
	PxED8=
X-Received: by 2002:a05:7022:ec4:b0:1ac:91b6:8dfd with SMTP id a92af1059eb24-1b614df3eefmr784097c88.31.1796933837819;
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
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
Subject: [PATCH v7 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:44 -0800
Message-ID: <20261210201648.76083-4-rosenp@gmail.com>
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

