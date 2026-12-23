Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031099;
	b=hGrn4cuAz41VxVezsazIw/EBd0Kd4w6EEzDHi1rjZR7DvVHvzlN0ggpObPYd9tIWjXwY
	 TU3egRQbu7SqNMzxS4Z0KSCtdRoF+A72p3O3TxxlyGJ8z3c1IGabVc2fIBlNoZ6SUamin
	 bYF5dmYwI14Vo3+j+7hSv32b0CX/+p1Ap/iy+I6vMSqPXiYJ/8pRwS0zX5aEQ/R/Ca8de
	 bkqYkVMEDFnCWRzn/MciET+/+kTz48ba76lC8lNq4MKLZlcfwFmDhKIqAzvwGMYm5q8g1
	 YeMzvpWB7PIynwUvBiYAKZxJqEcA4DUKbSjElE2ckUZ1eQrpPwHsMPiM7VwTWTpMGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
	b=QgTveDXQesUekKoCXKWyzWeIS+svfyOhO5zIgcZCii2u7RjnkAxlhyTvLwz39k2Rdjw0
	 GvR+xz5FixTp9h+Unu80iAY97iDx68qFmcwVD7g8u8sYm9fo38P48o+eNlxe0plPpHe0G
	 QahoVeCi0A9uOVlh6xuu6VhqrZpR1n/f78+qxpnK7ywfkzDIaJLIjE/w9/WQPWuXNpjod
	 ZqeAd4ja0FOhrrqDWX2upHP7DlUnb2AMOf5sf5NdnlnhTfQpXWvVpcePs3SlFBUM0spOX
	 Kao0vK78d88jmsz1U/DqOeUcB3xJ1T+2cAcbSDEoAnJMuuAeiqeQmsPve5hacR/VAMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D254606A681
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 13:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D254606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1052742f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 05:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031098; x=1798635898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=RFDoi1fZQnujNeGUVAxZuwaBGIrvI4SOfeg+aHvHpXNiBpqoUZYGHQWtvoYDlW5XX1
         hzuXEYPNTsofpO/1ZTCp/bAfAumMBJMd7u1lOsgQhOMNvxkdga22vxt+u42mCMvOcXcc
         Mq7U5beTj5FoQ3813wuHmuJWwY+J7wvqSLDxTdvJfuVTqVymFH3KqcMAno5gMihsUVUy
         2VQOe1peS1tC1/v6IlHxdfU3GCN95/9REkdfc+yO0Psg04XWGEP4Qp/0p+x3C6NE/SkB
         a3oRZQL95bMoRQ1oupr3o2MhXPayfFMQltWcV+lnvq5Jml+dsooX/X1V3qI9OiDOVdVI
         K0vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031098; x=1798635898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=z5iQdCljLHLdvREwAK9auZk0QBB2IWPHzDBfRGe1jCKqbsUKX+D6u3WW8taPm9RvuJ
         PhdzwyZ5GvgOqWkxCLjHELHddZpNdn2Q+lWjImcJ3Td097fPVao+f2TIFv6KBVC2ibIH
         Ddnusyafs09hQ6OjAeChBp+/AEJQnByIKhB+u8C2V+4JQiSWgKrCIoyhdNrqCnilfxMl
         mV53Bn1aqiXr1kGBUqxN4OuSMRq0eVa3+USgHEMs9lQ+k7NuKLQ+liZWL2MdpqEf2b64
         st/SctDBjEocbk2E42ZJOI80WPDQIAGuew1x7fA7s9sEjrYeue5/MI0GGJ40D3jkPNP3
         dwOw==
X-Forwarded-Encrypted: i=1; AL+hErE8Aq9RWvF1RjxUuTAeZDfLR+bAnMArgEL/TwMOezLYVDrQJVpbT3PzAMvig/AiDFAprjldzyZb9/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4RV0AmAjhPcB33GTWcqnQGQuZrafn3+1H7lghmpQ1SoXT1e7Q
	O/aAIHknVW/koWXQNuskupGV0KEI0ztNwVh5Mv3s5FHC/YpIpLzYQY9l
X-Gm-Gg: AZFdTZeUXXjKEK+/CrwMPNUufqOeaRM7vHbTwk9+QXZy17lEf4zcU014klsPqzTLNfa
	tOgtdC9aE5wIvEyi0RX+qQ/l/ccGGzBUTriTrWvQz2V8lbk/ZX5XlPm+RjGK9hK+NluJrTQtS0b
	KjU+XUhVC15utcto5VvWp9kU3ojqF0OpIdTORTBMp3Q6SlhMI5PhGP3j4Dtq9jhdQBU+Gh87N5R
	2Gr/RZ4+P/U4yPcfg74ZDf3GQBFVRemdKXRZmB3VwL3rdafb7l+TG1Mm4i+rMRIuPrSEQqQKvcA
	FEUkYp9Hu1E6mbPeMuY1udDxXbMamBPbjHHkjy4H/iNhpir/hgtviY14mx8a7B3/Q0ET8hY/EJj
	GfC7ZgDH4l1br+il9npYbPe1NZOxDN4oq+bw9MpdhreDoL+AyCm7crHKWSyQIQh7vZ1DDDJ/Qlu
	A8885oamaJ4b6Iv6oQIB0YBMou4fLFmYzP1jdUMBnYxd9BYiipgLfMTw/GrqY+A4S6BENcUJ9Co
	tl3mvzVjpi2ZKW9Vf3fFNTgRfKB+pd3HoceHZv0U+C7pr9xT82dCBk7tQ37BLxqYzkbX7UAvr3I
	kh1QzBCThQdT43E1mW/DXYwHezOFjEdtCB9mF085oGJJ9efDn69ayULQUCk32pjoEmKKaBpZaVM
	c9BW1bb+6SwI=
X-Received: by 2002:a5d:588a:0:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4f00def109bmr9969704f8f.49.1798031097488;
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:22 +0000
Subject: [PATCH v2 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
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
Message-Id: <20261223-eth_t2n-v2-1-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1032;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8WCq9XQz3lYiN43K0GLDVNI6DSa70lFY7YElpZz7tFo=;
 b=EcBwQIPNvqkiFddAcMv7NyxXQC6B4RONiUAaPdi/pIGFOATA6udsQ6ANd4XEaQc+bnA4JLhL7
 GIrEHZ+xbmjDQJYBhnZBrt4m6eJ/Bnu+72Xb55gMupdI4Pfca+gAwNb
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock definitions for Ethernet (ETCLK A-E) to R9A07G076 SoC. These
definitions are required for describing Ethernet devices in DT.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2:
- Collected tag
---
 include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
index 047a40641a76..b09be8fe2f33 100644
--- a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -20,5 +20,10 @@
 #define R9A07G076_CLK_PCLKAL		8
 #define R9A07G076_CLK_PCLKH		9
 #define R9A07G076_CLK_PCLKM		10
+#define R9A07G076_ETCLKA		11
+#define R9A07G076_ETCLKB		12
+#define R9A07G076_ETCLKC		13
+#define R9A07G076_ETCLKD		14
+#define R9A07G076_ETCLKE		15
 
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0

