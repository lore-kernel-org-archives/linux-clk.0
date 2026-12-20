Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790004;
	b=UrulVxbv8Ox7Jg9cnuFQZRCGP6HRyMb/t7W/fbrnCpfA0vTC8xLh0GGBrM7P2qKrAZbc
	 9xlPI4N4k9sMs06FE8x4tOYKUsEm713HmWdNpt+15Yw6UQsktpW6SEXmp1FatwPi5gZ/K
	 yQDW+SEMY0fmbAuhxuDpgWPEoQ7sIj5QvMxOnxNsqWdQpGqNa415BVw23wAPI7D/vIeZr
	 0nLxUjcf1mm3uUE9Mvst/oTrZPoK2ITOlYweMIZWP1Io5fmv+lvGFbCYlw4NvsEtvZhPH
	 b3qkVJuecOFmwVtQEVIj1TKCce7GnKrrsr9MoWzyy8uk+yOp58I/J+9phSEslNnc5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
	b=W74u6uCTVq/w/EQrMgFHPNxNUB7ivyC0BrB99Tu9zML8jJok5Kcn2C4O0OZxTMrrT0fl
	 QLDTNnqWnn8KDs/O498ZaL9ARo2gOZDOIni0T470ENz9R8cOci6+V13EQXy5vn8jNIN51
	 KYzd4r1gVpmu1oWbGVn3TINLTENqkIu2hkaELkZmBYUvX2yCdECUwDELc5KQFdI7I0cf+
	 NwwBix/mamzbanfS+pdNXDCSCVzR4xvinZoLYhosHploCwqT7Uu9h+PuuiwsXWOAjNaSj
	 AS6wIX9AbRSlQeqf0PJKMzG4Ky2RjlIA/VFnoy/oKmEQeAkAWE9AMQVAzxtJn/Slbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nx6b/64v";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E90606A33F
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E90606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nx6b/64v
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15203895e9.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 10:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790002; x=1798394802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=nx6b/64vWHrCAheJlxCAbid41Ditao49ZL94nNHNWX78RdWEFvCCNMArVQtWXEVrdp
         ++XERG91H+rssVG2xrO5vEJDlFTfWTfUACw0SZ31f/RaWxecPRdnx/BsA1ZUW/VImu5m
         BI0gTolxAcLOVGK3yRBKPchVULkA6VoXwaj25Wqy9bCrpaKt+fQDJlTdoAoM5Jkxk+Gf
         /iLbc9CcvYqiFKnNGWDOzRpoehmtaBAE9/IWYXqoosD7i9jsF3fdYP1toftEsdFcxAEU
         WQqDQQZP18t6lBtJqL8JkCWNMZn0dVSq6ooKtxYJhmsDwn8wZw+Ldq9BknPZ6imAuV/k
         qg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790002; x=1798394802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=KYrqhvqM5Dgumb86qSdD0imrqc5GfcWwTgx345UM1nKNcg2mtC5hXEyG96wOyP2Exu
         efQ2m8NfdF8rkCJrBw7Geich1P19GL3xdUE70pC9MaxCEylJK9gLluOwIab+MW3a0w0I
         RD1eXDyaYFZvhBQr3swyHBviOrxy0UZjFadmXvPjD/47sUlRbOrtwZyWoAPabqzY1Fu4
         Ry1ZxioQh7jhNTgmgmGqwx7OonV5t2p0jQ+432WQvwyLvGdbbBK6kscweRThHZzuu3Bt
         j+jEqRTwyrQTQhTLypZTsuFdvIrdejS7x0VIq/1uPOgqb+oND7RlKPZz7y/QqmJ6a462
         r18A==
X-Forwarded-Encrypted: i=1; AL+hErHWCHuKYZqSF7eJlFwZ1ES2dkVZ3JCXOBcV6VxoXQVATljIh7oPfL06b4K8a5LA2iqLSTNNm2QyVmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uET2DIa9iGWwt5vfDtDsBxJAXRJ8x9eQrHRUybXcnL69xj2vyRm
	zUuLx7LBLzGOOGK7Nnn4d8yd29qsh4U3gk7VsKlIjsxg5nwLerF5mLS8
X-Gm-Gg: AZFdTZd9WLGvAgS07jUUb4MZtGiDcnriffaA3UwNEo5NGHrOQJ2t+Y6BrMmmx3NiOWu
	dfQNsQYxN+W1xKn3EFHY+oCmtHr45XkA4anYVAFXXBUDBQk5Vzp3V6IrQmGeZNjUSE6P9Aec50v
	w2XNaxYAK/iJa0+WvYORYoC2IxQD7BwcqH39GlngP36sbRztUQkyyejexezhcgzO/KMSzBYl1z/
	neUIDtFEExN7dh+0NN10G/Ox227xp1AWwKttDK845oy6S9+qjBKFIQWqQbHMXK0xLXH4V4NRpCb
	k402ToN7yjd5jBIhPqmQ77HrtSH2YFHzQJCogrTuzzXvwld91cTHeCKFSztsPV7vqLwmvrPDbwf
	a4/6HWglACuKksPsTS2YOMJSxdonokclnI5AycgnSxoos+uYBzsj8Y0f9QbIDmibUiBSrdXcJbd
	N1+3XMGWMeFl0VsH8meEjV6yJfYeBUG7w35/cNceNUtExUdLVMT08f0v3WiHpwmFex1WGo/a+ve
	EBXDIxWD3sQ8dIGHUv9to7GZz4HrP2Fg49opO00JJY6dqT7S9uRQdQRepmJS1SQLET1nedq4swS
	v0Knlx/LekPZIUUGzNv5jbr/KnX0KLXLgrofubfzK8qhcBZBfpP/CMv4oBttS0dKEDkwrtRaqMf
	lBIIfgdWYhco=
X-Received: by 2002:a05:600c:a09:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdb258ba00mr80255765e9.16.1797790002031;
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:41 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:36 +0000
Subject: [PATCH v3 2/9] soc: renesas: Introduce ARCH_RZV2H helper config
 symbol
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-t2n_bringup-v3-2-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=2100;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=86Ub5XGg/522tuDw0g80lK3FPeVF1surZHyl2UUehV8=;
 b=rLyBOIwtRjohQner88XH6ZvYAKJMJotrdAs0qI17mWacRPb9AJcH96oHehYNP0uJmt3+yO27L
 WvWhmFjbieLB5oGIIyo3a91978YtgXt68FmxaI0r2Uxv2xd/iHGrTF7
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/G3E, RZ/V2N and RZ/V2H(P) SoCs share a common set of Kconfig
dependencies, but each SoC entry currently selects only
RENESAS_RZV2H_ICU. PM and PM_GENERIC_DOMAINS, which these SoCs also
need, were missed and are not selected.

Introduce a hidden ARCH_RZV2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZV2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, including future members
of the family.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 3afa7e1e075d..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -70,6 +70,12 @@ config ARCH_RZT2H
 	select PM_GENERIC_DOMAINS
 	select RENESAS_RZT2H_ICU
 
+config ARCH_RZV2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZV2H_ICU
+
 if ARM && ARCH_RENESAS
 
 #comment "Renesas ARM SoCs System Type"
@@ -424,7 +430,7 @@ config ARCH_R9A09G011
 config ARCH_R9A09G047
 	bool "ARM64 Platform support for R9A09G047 (RZ/G3E)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G047
 	help
 	  This enables support for the Renesas RZ/G3E SoC variants.
@@ -432,7 +438,7 @@ config ARCH_R9A09G047
 config ARCH_R9A09G056
 	bool "ARM64 Platform support for R9A09G056 (RZ/V2N)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G056
 	help
 	  This enables support for the Renesas RZ/V2N SoC variants.
@@ -440,7 +446,7 @@ config ARCH_R9A09G056
 config ARCH_R9A09G057
 	bool "ARM64 Platform support for R9A09G057 (RZ/V2H(P))"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G057
 	help
 	  This enables support for the Renesas RZ/V2H(P) SoC variants.

-- 
2.43.0

