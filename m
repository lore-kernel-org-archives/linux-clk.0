Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668321;
	b=UaMEEE9uvqPmAqAVTiDsZSQ3uaVz2IYaYsa0ORsPirt/U1qNLtC/WpO/ZmEcwlv2oSvq
	 wDp4YIh3krYgG98va+Le4CN1BQZ3M7CX4zcZaaR8aBWjLQH6PfHYp+ArLvC+N/3seVHmk
	 qJaPrgvuvvRQpoXa3eSuCQ3VgQI/RszfhYsirh78jE/3Iy6MombAXG5ZPn1BXUS3L1Qzq
	 VKZMeXcgzKP4jDRGcn0hu/lDEjWivVS03Ja3LREQUdZJ5ailFH5CNfOaWkgzyLT+t9l0d
	 ecl3wGrPwRQM3WRXwJQZKebrOvxmnyjr2THeDIJExDmU26/DoOcZpjX2ZQBCDumjaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
	b=tex1bCeT81NmIyui/9+tnvP5ZPt49DnvSOU5Dq0Ba6yGcgX3VC24r8aNzd09Pbvy355q
	 SdKRrU4CqkKFDljB3XKXEPHh+lzAhGrvXW4sSzXM/tQ3I1zhlZkRt7jTgnrYtezZkdj3x
	 KyrWKjSiK6r40pIrBliA0sFrt4gHNN1f5VDGeiLTQel/rqIVGxKEfVEBz4IwIvnZx6JwK
	 ND3dgOYk3H84ItSqfCLhx47jXxGzrMJY2Dq1uQCAbWin6LgiJuaySzNqkrdA/oQDGgq6m
	 BrYRmT0bT2Fki5yN/sTyyIVXov24zQxh4zCBEAP9Gs4rhHc9V/jLhLh+ueHgUDuooCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33319606A691
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33319606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so3060245f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668320; x=1797273120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=bUsBvVIlnNhwCvARFwGiaGiItSyoNf2kh5UZ/DV0S5hcXjoFx9lgZXPhlzc9+1Dwne
         ID19Hi70VViupj44NLA70C4uiDlUxDP/332SlLnkWZHGThl/2tO/BTEE4uVKbGXSXy9X
         8IcYnp6nUReWK7Ty9rj9djce5BNSgKxb463nX8xghlOJlTbCFxmYQumM2VqEet30ZE+0
         RrXTdFboavNL5p9R2BSdCq/9m1W353PQRsbAXpmxB1MQ0eafSxBiQwVEPs2GtD31epve
         2p50qurfxcIrqew7TGQfhJZ/lBX3AS6s2jgAR04nwgJC6Yk0GT9UtfJf01qY9J5NNMDd
         qI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668320; x=1797273120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=2guTWTd/blT3cBZHbMftVODggBEKk4lqYfIyeY4Hdkt/dGMPys6agRVltG9On3Qnkx
         KN4j1753OlgwanJKV+Ab/fGi1gQz6ue6gs5XkYKknNdxEZnZxrz7pnDydZ0ugZjPwqaY
         s2fM5grAqqEGhRMevyVh1QITpUFGywtlPH9QTZeNr0m7f+Fi7Sg4R1iO7qT40ErvynAt
         9UPtJbJAblTkJPWwUn6Y/xjcDzQ+DccaUSxMeU4mfZ9jOTXPtxdKFoqlXTtAh+dCgjzM
         EEm0pz9yDzyIqwNnXbjAt7vHmUpaV3N7g0FmCp6weTRfgrgDdBcxXOPjscII8jLTTICW
         blOA==
X-Forwarded-Encrypted: i=1; AL+hErGH+BDkIbWi4X6jiBOfV+q3qdpL5nfJIHAAx7bTZAIZwz/YLl+yfp9QdkRSu/S08B4OX5hkEoRsPdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKaaRv4XmPjT4U/GwBKIxEPEIDfakdYsmsIGk2YsxbmBZJrH9M
	qxiGCU7k2JBVRMUW8Tenqt6fB+mUeHcAvOgJAaj/jbfMUQsGBTQH5b8n
X-Gm-Gg: AZFdTZehEZoL9Rq7bY93EprX1xKu6NIhPsAKX3/Va6V83Q6Z8r7CVKrqAqUWo1k8rQQ
	1RTUzy4cYdaXbZlkpBpaZ3Qsu10EScms+Yj1TuWgEntCizy/ARdf5SJ8XfhO6i4Xc0UDn9NDAo4
	PXeL+z2WEi2n2EOa5KxCNhWpTWKDx0LKZ+ik1DttUpZrZWFLmsQWw9LWSuNe04B2ZET86aA6e1Q
	PCfBAHKMrBhqUJZ8qnd7eCZnSUXk2vJ8gq0X84QNZ+SY87TJustk97qQrGk/rnHw+apeK74wTxm
	REJS5PclEjsty16RJeUznkr543ze2MCBvrlCrd7RdOquQMXdStsf+ZGgN4IPfq1ZYkGN9xKpHtS
	klO5sc25mpm79CaU0iK+ZPcCuw0NPmfxGR4+UwDvwXZkQzMX/QmXbGwyLNhtlE2dSb67Z96cmub
	CyORlfdjPAL2+UqloCPccxazt2UHUM6sKKP0J/MM3utsNyXPMt250o3gzZkW5TCP2oq0UaHbMtt
	DgUyz2nyditxYDilYVj0WvFDKKkWBT7RJqNDzDlADRvk9Pz29y+ZDLi5gUzVTZRQkAmWWRKa+5r
	2+bBV3UMvKnOIVwDOoJWCPXkFNkp3TW4tJ3iFYXeDmobfl7SArjGSMgqhdQttIaK
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr20635674f8f.42.1796668319683;
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:57 +0000
Subject: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=851;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=T5hhoUONAhw8DX307eNEIUu18t1Bg2aRuq8uCPSlwhc=;
 b=GjlSqR6SyuYy0jd8s0S39O5XOhFmZqu2uxGBgBX4UHBF3xB6oMGL0zDwbHkg7ckIB2gf6sx3B
 3Ph2oTENS72A5yrSuow5yanvDneiBBmu+L9994x2NPUbqLPfAASbgWv
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/soc/renesas/Kconfig | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..d6b8bfcc1d9b 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -390,6 +390,12 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

