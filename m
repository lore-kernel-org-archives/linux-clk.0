Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668319;
	b=pRboMWd30/Jk4M+73cAnc4AEbi9C7sJ/GnHZN5ZNnjswIUAWnw2ZXJDsk2rVsoDuO9Ed
	 t0srjW0rM753rZqwm45Mg63Qd3X/knRacFQHAgWP+/qBDkqg7JT7h8P7eLxpxmv6fJ5wF
	 eTN/5Ciacgdc2XjZyjyTOfvK4l+ue3WX1Kww4tBrieXYwjV5vRwm0r8ru5egqYjyCy6EK
	 9qCPplXK61pJ+lDBSdken6uuoA1Tt4tQoNVydVz/wi6VBSgd27G1J50FHMvXpHrBRrpJa
	 eBwYmyZlggJT7TwLkS2aTnilviv3gzqLhaoKgZVJqGY+B4SVSAeTvZXrUo2OI84f6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
	b=T9JNN9HzalXn49PNQhcWF+7ZbjGeTW/+CKeMVNZQYNZYx+edlMoxR6kx5WuvLTLsj3JH
	 tLOb15m4CshtlWBGmLNX6TeJjVtFPeHVz0MpznT8TGmqkE0d/9o1JsgAFNPlZo2e3hNMn
	 F/GTZu8l5w/xjeS16G3/A7Ek3ItJFBvpoOYSsrmY2Iqc2m3294hI+Bxv9ZnshpmBRUpOY
	 u07MPqP4ZZ6i4tONsp1giB9S8IzcUWKuDc1SVlrGU1AflFmRs7/JWLTpnjPS7nJ99JuDE
	 oXi/Wz/t/i5pnBfuccTkyH/dGJ59mwvnASWp2vRiV3bROkER7TjeVKnRa3Oto/q8PtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1waXZCB;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737EC606A330
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737EC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1waXZCB
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo97582f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668318; x=1797273118; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
        b=j1waXZCBFhIhKa/S3a21jYi4SpHLoUBvsc4ISfdENwP7QwFN7jm6s/H8M9FhDySV17
         2eQXNlHCjUTlIOnZhLPJPeSW+zob1ZkmrMvfxjhiaLxrdmv2NWvMAjtKe3ZHkK5D+7WL
         62qCq7AqNwOt0W5z+yxXRIHlOXurGxnQNEWJicVOH21ih4pV9livNXH+g8YuqahYcvx7
         uZT8ZmooMAdqgKNjUqUIVMgggc0AouusxZuIJKV9q432Hsc3kz7SRRohxqgNIRqjNWRc
         m+BCNbC+PQqbk91KiUwLPX0VwQ8uLywFdGWViicRmKYaQrTH6ZmJL8hFPqwR8UuGnuON
         9WKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668318; x=1797273118;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
        b=sIUlFjWj1AeIA56nToYSLB9MnpzIH81slcMPEoH7E4TqmAFo6pSDq8td2wAB5DBl9a
         oPY9BOsnrwBFxl0iTj5Yp8VmKIZif2h4R+7mAze8LtGE7l8dY25NVxTYFCOlqAUP2ZBA
         6ABn/yApEdGp72DUfWVhsXWxke0Mb+k+Rsev/favtvidrsl4o/pOS8w5wqPH1b+rDydQ
         bWHR/sVcA36TT6Hqg6JMFQCtoN5FxSmNCgcNi4LJmOdyglcBJ4YVpONmUlzsYFYRd+Dr
         /QnGc0OyYtb89nCCoX0HQADyVHdWv/OYpinfZMP/Z55WCGdeqPOClkvGXLM2Ukhu76YT
         o0dQ==
X-Forwarded-Encrypted: i=1; AL+hErGVI7lwD7ZZHWyt5Wa9d2LynY6rS+sdT9lvE9cUM4hWrF32HntOLk433gTyxnV5cU+NR0LI/nqT92Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFApCyM0xtZTTj7JY/oxborLb5AEW02eoVWtrZt2uBlt0IOUj0I
	0JRv92uI9pkmA5u0iy627s3NLCOqFJx2+1iNu9EdvdeURFqSuZUQY2M1
X-Gm-Gg: AZFdTZcnwhI6n8FEkof9gmhb3ejEfEbkQnWvKG+zFeg+nGG3lR/h9zDTXKI+Qs8kl8P
	jfjSV/s6Ta+QXoRFEygpt1JD3JW8y0I4BZc4fv28DEQLRPW/qVI64Ibldi7y/yRfZ844VRuq6/k
	DvISezwEC8AisrAMjbCjPr2qIOaK8zPIkIaTuuDoQUs8KiKAPAHRBBemMx8oT5veMF13M3ST/Xh
	bToR9vF5jQ5QToKzLq766POLeSYZB5Q2mCXCfBo+GfxepnHusOM+3lxYQ2x/dWQsrkSJxlhsF7L
	tvAjr4z8lyLioU8Txb+Dux5L6BC2JgiHw+Xp4BjwrsGlw4g4suId4KtVs0HsMoz2GzN1SvmXi9x
	oSRS2bkwdqkoK4AKRYlD6Z0ptGhitzLnI3/gdluuw59f0KRx2Dkz7WIvwQGMaKeJu5g9bOciG9a
	I4gqGgb+K7q9bmUksZko/UqdKrt/1fdhhpX+jmjWTRSjSifq1YTmK/LxG96WUhOn/xqvCtQLQOP
	L0OPiu8MOEfG5TynoUgVVTbkJUdHIGootxbxvbVDlr2gsk6OQgJ8sKf9g7eM4iPAGd0iOvjp/Cy
	mswUucmnDuX7J4+wUQB0XGi+M8Jr2RvIWq00R7QHotT696FwSGc751bgHkoARqQJ
X-Received: by 2002:a05:6000:4b16:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4dd7c107e67mr850603f8f.17.1796668317838;
        Mon, 07 Dec 2026 10:31:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/8] Add RZ/T2N minimal boot support
Date: Mon, 07 Dec 2026 18:31:55 +0000
Message-Id: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAJv7FmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3RKjvPikosy89NICXUtTI8tUc7NkExMDYyWgjoKi1LTMCrBp0bG
 1tQCqR2XqXQAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3056;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=t0v/Z0SAAmLHtY5FfuddVo767xV6xM91ftNnLpz+dsw=;
 b=2v2CARIelEkXhiXARB9muKUlMZrDMfTVXhHzA/5I9IJCZ+jp32CxmoXbJ/+qhFkKNBlgsfjc2
 IwmZFXhrgKXBAnNl7JxpmMLZR8/RGR0UwUhkumrc9e5IF0AMOqD97Gd
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Patches:
 1-2: DT binding for the SoC/EVK and the ARCH_R9A07G076 Kconfig option
 3:   cpg-mssr binding and clock-ID header for RZ/T2N
 4-5: Preparatory, no functional change. Add cpg_is_rzt_layout(), and
      move the common CGC/CLMA code from r9a09g077-cpg.c to a shared
      rzt2h-cgc-clma.{c,h}
 6:   RZ/T2N CGC/CLMA clock driver (PLL0/1/3/4, LOCO, CA55 dividers,
      PCLK factors, SCI1 module clock and async mux)
 7-8: Initial SoC DTSI (EXTAL/SCIEXT clocks, 2x CA55, RSCI, CPG, GIC,
      arch timer) and the RZ/T2N EVK DTS

Dependencies: the serial series adding RZ/T2N RSCI support
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]
and is needed for the console to work.

[1] https://lore.kernel.org/all/20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (8):
      dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076) SoC
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: rzt2h: Add helper to check for RZ/T-family MSTP layout
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  30 +++-
 .../devicetree/bindings/soc/renesas/renesas.yaml   |  14 ++
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 117 ++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 151 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  51 +++++--
 drivers/clk/renesas/renesas-cpg-mssr.h             |   2 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |   6 +
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 15 files changed, 592 insertions(+), 112 deletions(-)
---
base-commit: 792f9781b4715dfea58b4b9ce453690ba59ec10d
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

