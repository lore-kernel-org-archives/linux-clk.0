Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624497;
	b=UM89BkglLWV4NNsAvV7NMe0FKDvv2MQOCiBBqvG7jBEMNuT5h3Ihr1djQSzHo2usL5aE
	 PRHO7Jpc3cGCCK7xSt/k23EMZFxnTS0m4KiiJ8vFzYPXdP5b6wcM9M0jJorwrfOcC3j2N
	 YtdbJjJ70PlzwnAgm6SkOdoXQ9AS86HksYqOXqp4W2eFzd4M59uXXFNWHjAfkstQUKhgD
	 66DpYhwvGzGq3d/eT4UZVY0sMSzNVqcaZ1a/n//mXIbdkBWg3Lf1u5dy2hZJ14t13vts9
	 a01/1aWWUrpEIMuRE8XGRI6fw3B9QFhKe3mCY93059rytimGV1GQpiUCA6pQHOIypsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
	b=3ni/8ro37ZHTICASXgDnny91Qiq0D+UCUSLNtDL9tnY9vRl3JIxU6nTZebbke5H+Aj/j
	 Op4HSnUfxNRfwlEOArsVkTsiqJA8hDSG9+D1T1IkwAAxRavDtvlVDX16I3byVnbxJWYmH
	 H4lrl56eyy+3I2F/0FaEmpi8GtBNE08xzkuZxvld3MZnqCbPvz0TPSpIzcNtqtPPKfFV8
	 PMugM/nIbQ/URgQH9Cw7XwNrb9NhGJ5wVRnpWr1Tc+mL3II+rw5dtEoMxqSDThUxSUYgf
	 p5bj/DS9tueHsPqOkz7WpSdq/+qeJTSTubLhQ5agSplyxzULCerfI6ZvslK26N+eZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wb/xkYrW";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733A3606A699
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733A3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb/xkYrW
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee4098b973so290595f8f.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 12:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624496; x=1798229296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=Wb/xkYrWqFvzPXkcZuemGUTil7fgChdfK17DEKMNwFlskhhB+w0NXyHrSMGEcxPssj
         DOZJNCcx26nK7YTzTo608VNJEhfcjSjJE5YqmkrR+aZeXTx1tuawOKiwCXTVaIqG9anG
         A4c4tqIbuz+sjJO7zNXDDPlfv2fgy08p1FdYfujTceN5gJlFkxYUf35Sdr48vkQRA3YM
         NUQTvtfvLpBggG1v/i1MSfw+dNwQVXvSRZO1LbRmy9nBdIx9M4TeDQiCIyXXkJGifUDu
         sdN6F9Tm3PD+6vE0Tn90OcyWPLL+djhT/ZuGESZjmWTyixhJRZMQ0TBuIuToDxlkaKnk
         ymrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624496; x=1798229296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=1y7QTr9Mm1xzWySUaRwXh7WmZOSgSt7XRPIg7+cNw8MnwZHEgF4oDCG+Ayj5t34fIZ
         qqtMna63qzak0J7sFWsQsgKD+ImTGtJuhdNIe7YOAS775rxd0ZxBaKE1gDt9F91JUDuc
         HszkPJSz+nBglVevPSEQupJ1r1Lhewc0jf5E9PtZeAzGC3TYja1N6vzPrmOMpkCiJBaK
         JRez79GPCN8F0tx4vhr0JaYFhu0nGxONx/Asz6vJGPwxpc8Ys7DKZQd+NOkpGpo1Zxfa
         YqqOE5g6mT1q4X60OhNEZKHTWRxhr7ZeV6noBHm5KZaa1GHfA5nLssF3tQ2lXmmieJzC
         GsWA==
X-Forwarded-Encrypted: i=1; AL+hErEdJXNCTS1/jtPqCxYV1M3vpuDZp/lhBvoYKqA61EQet0RSxYFmjVSmyBYBbodf6BL1jfx31vfQ4MQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXwMcF8aexe19t+N260kuI3ZdbX3V05Pn0o6RktfQ56PqcuRDX
	VuNEtLGvGWR2cBUkDxoJUIi9Wm9aQuY5OJ43IJdhXWnALAblS3iVOc9O
X-Gm-Gg: AZFdTZeB6EaYUSwZED6KxmLtRUccHPl03rmHSEmYPC8TpWE6zF2N7X99PoZzyBh09LV
	ZfmQKLVVehEzbsD0zaAcvCRVU3wBjyX+yRLv7gqFnmKzkv9QoIBAv1QQLzlGLatnxCA7uYntt9k
	8LMuGMf5wfVeraPziFj3LjuRb3SX0ryHNCVB4MNeuCRF5eOq3yjJRAc2I2rzOykCCMDs49y+DKc
	0M67C+kylKijXkt3Sap5P77AS2FZ/4RCaYeLSgWCHYgkTZw6g3WZtobkywL32h+mtq6pszENMDO
	Ra4eVK9TmL9il6M6dGiF1luvLc+pSWJB+Ks2yIOikVvasWh4n/S+a5OZPRbewUYEXw9C5aE1fj7
	yJU8pDPuFjNogRgpUzx90CoNYAHmavkXE2PJt18y3KHLkcQh5PQyjOjYo3lNkqF10uxNGfdvWFF
	1N9+GxKHiJP86zMN9mOqRl8F4n+gGFONDNEh1mn5uCx+tBhn4yR7/BXMrzBhlg0AbITIZvxHS0z
	lVlpTpZeMw+wkjH+l25ANWqTs/f/YC/2QyEOuARgbfx6FPp9O/4MAnogtP+7pvbiCFz8eusbln+
	PW+zolrxdqfvr8rUexH9ohzRxZxCXh3AWq0HbvWSb9TwBflE4ekPbsB1zcAMYT6ewYHyX/HSc5L
	H5Qcx56KN/wzOWQpa2fPwFjcMF4DeBFJM3w==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr10087272f8f.23.1797624495809;
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:12 +0000
Subject: [PATCH v2 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261218-t2n_bringup-v2-3-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1170;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=1vbOyH66u8I4BCw6AIyL1wLvrLldJAIeVo4IvZgGCkY=;
 b=1o6vRXuJTZG0UbyPuexDLJVKG19/+RjODeyG2lChISIs8346jXKKCE+h/3X53bIgZqxvvsGJs
 183OSvvapOqBXVjs0biVX2gW2Q7p4V9dRjJYYzN+z1C5idTNImdJTQi
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

