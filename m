Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668321;
	b=Y868pfW0aT/d04DsShZvfpwFjOiiZuNcdg1SzyL8HXSJWuPGSEYN4QZ0SB4m99XV+LVy
	 F70kaSSXFpDP9UK4xpH3dw8nSC0lwCoFM+ocoitZdPPUre4f3vKvS+JSpL14NeKExXnah
	 4v4SBTuCpX8qhipsywaBCtDViJjjtFA62srykbXfrjMKX/0+bMjxDCMZwuqmXPD0RGo3m
	 /C3W9TTUI56+xYpLqy13eKJ1+IwoIq575lYXmikXFUSBCBEzu0KOqJ6NWrZFmzy11yYkf
	 uYUDPo2QBJQg+Vyu7ry6fHoiWU7eKwhLwW256+emt5frQ80wXt+p24kNQsWZpnVdIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
	b=LEvk4WvzMSzlOrRPPcI7O4ZKRPUlmGeFmEbv+zp+0lhhft0T0WP/8Jtlpb9gzSR350fs
	 HTjW5rLGR2Ag3lKu1X2Tl8yPyR4niaViFMbisgxCkgVNx/cZAFDnxljgJuT5B+TjqH3Ua
	 CNgQXxfqVmGD71FP1u5bQ4vYvgeblx68mxaSzcHnvNkdxNr0vCrNHk61nmCdvSSzGjE8o
	 SXynYkVZzzFwq/BfFlYgn+L/Xv0IXl/T4UW/Xv/nfhiOXjELMtsRu7Bvs83KEK+2Bsaen
	 Yx4T3P15+vvEJ0tWHHEB3vuDwbOXsaTwQklcBGhsI+ni84jyNsHNC7Zk1zTHghzHodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35AE606A686
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35AE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3100312f8f.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668319; x=1797273119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=mVk25M5FJicejDC64SulbZMOmSdYL9KzNO6CLNHKuDJ97tAl+VxnMEExx4NcXnMBMv
         BQwSgfyGEJQP4Y9Gu/debrpvLSMkYntj2o0OKndA+RoBPsDxOO+Ewq6tt9rNCqfh+UuE
         rP40ybMGU9NbZdNjmjIGlbs0JP7nr2OszqA1DgGFrK59f6m9Xi/ssOh7pHayGp03/OUx
         VJ5MxU0Oahswt2uLCq1pAwSVgMp0Y1IXEJil/rmmtFHatRuMDHoQlinQPmt/X9DYYVI1
         TwjtcWgjBVTPRWgqTpRf21DLvGj1IKZRmTVQTRcgjKis5eSreRr13c4hFu6gT1SdPMt9
         M/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668319; x=1797273119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=eGFAkFjtN5WpDQP2uwVfBpr35gt2pijXNlMvjmh9T2K/18bT40VUlLs++rEnpKKe2C
         ETNCL9YxxMqaaPtf5Yb/TfKwXS4TQpdGq6RgWWa7XNPbdZ64sysZd7MfRIrRRSmlrZEo
         UFsiIcHt/rGRcf28oT4inT/txXza+kG8toqS5+X+yX/WZhtIf+lr8TVuerTncX9GaQ/4
         92TG4t6raml+lC8HL6NOtJs7/MnSGp7Yyc9XynDLDhdkmWfEkAGIfdlIqgZz7bTk4bOq
         uIjOMdNN8Y0zO91uJhuDu6O75tKyuRrJTIoq9Wo0RUefPqcXj8t1Y9NbKhsPsGdwdlNd
         xBCw==
X-Forwarded-Encrypted: i=1; AL+hErF/8KcxljnH05r8OtxSr0bsR5gph9ZwxJiIdJ2n5NXqMwB9x34w1ZznnIjcKf46sJW1/Ke9qdrKhTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Zda8kfI8E33/OIMa4/oqDMF42BV6iCWtF7dIkEyAl2XNukU5
	aNLIQwMfU7r9TdpOuVO7gYl6TvF15lhwIVjtxrpC4cYtZ54tuDLjGjJG
X-Gm-Gg: AZFdTZdNmPundMNuXit7kispfgoTc9w+n9ge64uSpdBnQ3ooFexEg+9YZF30zeWh4jl
	4Ko7YCTEYdWlYuI2xK6AaQ26cLEdp78eQSywNRyZZis4XBQlyb3N0KPnA5Bi+bceiIWNWRyPVGa
	xBfE81dYsYqEkLw1CJM+qsQGG0TPDNiNGBS9bUPD/6ofcI8gCgPrfFATHHEpnBrscXsY/MsVyId
	p30vF0P7PCeCrozEm9akdfHlU6NutHFmRFFXh3go0VVgcygNnh58ZwB/+p/K7o/f5Fp2A71/B4P
	Y+cCN7+dEsxYLXZnFjddyEH0P2GtKrj6Dp7BbkVFIyfC65+N3hJZlbRTtY08kprCpoKYLVEkCKe
	/+YIR8vlr5/JfJigcDY49TuumwnZgzTWlVbu6OflHxsIjRklyPoHhzO7grS4CebUWOE9ImRRUFY
	b2YxVbf3SpU5gBoEidaRfiJy8dGKqF+dBieS4zNJ3deBFCAarfoenb5QizcvIO/w3HCze0rvwoq
	yEEt9MGL3HS25IAe5BnlR59CBrg1yzLy1QiC6h83iT0gkdcKQ1VWCwYxBmcP48d7BPPWgzrsGlX
	BG1r6Pj3BZdOTGHTCKTWwfwSfOxKpfLA9JV2tYyIZrKWJ39iqzUO81SCRUAGMQix
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr15038731f8f.4.1796668318736;
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:56 +0000
Subject: [PATCH 1/8] dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076)
 SoC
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
Message-Id: <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=1844;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=c64g6fYCJfZ5W4jpVg0SSMG7AyVFqGhfkIXgjD43Cq4=;
 b=elDl7u1shkuTuYopIR1uZHu62oULEwqArCrsIjjbGjGLqVmQ4ERTlHTt0e2FBPxfa2OpIuozR
 hn6CryZVsqQApK3aIt+PByk7IQrcV4mnFYQSvwZCdp/skdpvROWqCf+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add RZ/T2N (R9A07G076), its variants, and the rzt2n-evk evaluation board
in documentation.

Board documentation link:
https://www.renesas.com/en/design-resources/boards-kits/rz-t2n-evkit

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/soc/renesas/renesas.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
index 1673005a3d93..06a89f1c3165 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
@@ -572,6 +572,20 @@ properties:
           - const: renesas,r9a07g054l2 # Dual Cortex-A55 RZ/V2L
           - const: renesas,r9a07g054
 
+      - description: RZ/T2N (R9A07G076)
+        items:
+          - enum:
+              - renesas,rzt2n-evk # RZ/T2N Evaluation Board (RTK9RZT2N1C00010BJ)
+          - enum:
+              - renesas,r9a07g076m30 # RZ/T2N with Single Cortex-A55 + Classical CAN
+              - renesas,r9a07g076m35 # RZ/T2N with Single Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m37 # RZ/T2N with Single Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m43 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD
+              - renesas,r9a07g076m45 # RZ/T2N with Dual Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m47 # RZ/T2N with Dual Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m48 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD + Security
+          - const: renesas,r9a07g076
+
       - description: RZ/G3S (R9A08G045)
         items:
           - enum:

-- 
2.43.0

