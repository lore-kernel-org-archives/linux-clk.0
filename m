Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624494;
	b=ZP7Aqvwyf/yAgTkIs5YwrBUq/9rrEKL3IzYSyaODcHXGDbbAvEE64DwCHqPla4dAA/pV
	 6uV2vfqQAtH27qsGDNJPj64nO6k5V1hAv2GYWZeFTB007d+MOQWnZOyA7F7M/kbgHAI/g
	 6sjRHuXfw9pxFFmaAGHAY/ShkN4xYCtU1eL0BvUp8q5xDMM2cj0C4AeDJUQaet2KBM13K
	 KoaH8ktXqTlxNNLEhTp1s0zy01S0WySfW/I8coqzLbZvkuSoiIrIHN6sOvjV5SXaiSuMd
	 mPRQbkpESHZB4U1G+crkSUEt6bzBslLlO56d/1L/RDiM/LAvBH77QW1dTG57bHn5Rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
	b=p8j4pnd1ovTwyYzY//nU6F75npliBlw+FoKObupWRRxxcxckKZA8orMVKdmsbQIAlCvd
	 6rjwQLeiXb/8nXH4bIg98qmW8trU9snG7zAMvTkrgPigbL8T9y6q4vflZaqO6ZYcRNjeb
	 2FMN2VRKvJ6Bvi1HsNpFhVXWtTL/EMyVD5bgR9y1eClUmCJP8e9GtdNJxaZzlnJUDkbNH
	 5zhuw9gphcJVhNFFMurdbfvBVH69OhrX4pVNuqCWl2KypSXMLioC8P9OXnofJPxSCkaIA
	 EzY372bTL4gBOfmwjs1ECbewDhhkgSSZys2nFZ+6oGRXLynmuC6JPvG+qtBTODeDGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF066606A32F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF066606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a32576da88so1393475f8f.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 12:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624492; x=1798229292; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=IKVobB8v0wxPb9fLknktdZ4/C8DQxztPdBQVYPGiHh2rHEG/kgFxRgYzGuRbySZlFF
         m9Fsj4Ircx4pjet8UogI5g4tENbAu32L7dNx+DqQFxNWI6fwR4421ppFyV4lbrGnXyKH
         PC96XzHKJw6TXLhTH4NgrA7N+V/xyT7mYsCHaIGDYjv/Trgb2boT4A7TsEdw62aScBjY
         Hh15X1+Ml+Zr/DBCSq1Nh1uJE6H9m1v8TJ2K8VSH/YCLgcCk/WEHsekoO/Et54zD7xOa
         bF2f5smWjVG+x8brILmUd39zMxdQTOy4mhSSWfLOyz4+2vmbGd+whybkam2A5Wm5EKVM
         BKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624492; x=1798229292;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=mLWhb5dLMacQ8TZsbdrUovt04+QLU77og6RlX4I4HAWdM+I34ZM/H7j5+mWUVtOIwi
         cgHwIysW8x5vI/H5TTUYP3eEL9Oa1cB47Zrfi9bU67cGepZM7AQ30uItmnGvgJ0sNRRx
         1NLFonzof7ORi/WRBgwg2pa9BsKtEW50cpxhOas0EsiK6wr/q3W/QqIR/eMiMLLrBaAH
         j4HtvFyuRzn7Mwkg2ZvvbAjiTrlAg7TRtLiwYOECOwff8oXweg7QbkAb5HWRe4Uz4GbV
         iY72oSRgjQ5G5gPP+m4xgB7edOdHnuAYSlyckqITRkfXxv8UPQWTS+RhmVbKAVEJfAs1
         mPbw==
X-Forwarded-Encrypted: i=1; AL+hErG1iYemM7SO1Czvz5j77E2rgeSHqudNRIJ52vQPOVjZ5kGCC/uSZLkkRyb/mtFiz1GZEJyv4A6YkEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7gXcooMQ8vcuKYIQA0VeulMMRr5AdE9S3sKH7ZkdZq94STbSc
	aG242p/0jUTcp3a2ThCCNhAyBykAzHtjLiTpruzmaPpfAj3fZlKwHmRL
X-Gm-Gg: AZFdTZebklFN5vGvzOtamUqdneq3HPkKhfbwo5sk3ErpRBD35kzzsT9h3I6ai+KSUu8
	yHZD6lPtv9HOxlu+ZT6ZuVxNLX3nD8uuZG+4FmvDPtCQSxkI4i+BXcsIOyXscoD2TMYOI1l9NkN
	ds9V6E73Zuu0E0ssHWyvOQxlKlT+5Wwh/aEA/J+ahgZ45FiLF+f4n445QwAt89qoRa1jsBFP6D8
	6HyGZNCSnMzOI+cbLE4UO8tdkKqRX1xSNElO+/lQoKu/P6T96/Zsupd+dCc+x7MVjunDolaSqOW
	Rc8v4fvwFJkpVPTKQPX2gJUn2555DdOn6kTRxgipmGJT9LNWuG4qDyryZdKijKBEmoEORkbuhsn
	v/NUhTUzQmSlrTZ+exkjzs4JDX0YSqb7DfprD8m8NeElwdopaSbpw/X9JtaBDXJj+tmtkPiCpFn
	G2W5pkvWJ85pr70Dv6VZcKuZodswveeOccpqTOAlyLUXoifPADY79ODUXBwJP2EHlJBiU2vSTIQ
	ldF+hRUphUQizplA+zTGMPD4l9hDUwP1EgBKi1xvFVXwQZ9BpsfS8W5LtWa490SQHy8ktD3eXLJ
	gaMGZuSjXOeaf2+pnRiuyaUvpuCysdGur00UjED2Bqv4WRJUkPunCx7Pq6MvWaMGKbg1LFZB/sF
	AXGWh94V0AZk=
X-Received: by 2002:a05:6000:290c:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4ec1a883bb9mr11848571f8f.3.1797624492097;
        Fri, 18 Dec 2026 12:08:12 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:11 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v2 0/9] Add RZ/T2N minimal boot support
Date: Fri, 18 Dec 2026 20:08:09 +0000
Message-Id: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAKmSJWsC/1XMQQ6CMBCF4auQWVvSThGCK+5hiGlhhFlYmhaJh
 vTuVhIXLv+XvG+HSIEpwqXYIdDGkReXA08FDLNxEwkecwNKrBVKLVZ0NxvYTU8v2jO21NRDVUk
 N+eED3fl1aNc+98xxXcL7wDf1XX9O8+dsSkih6lEqa4zW0nTWl4EcRRPLYXlAn1L6AOl+V1OrA
 AAA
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=3169;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=XKqQAWxyhdDzUK0ltBAA83zqKSXLzUeAEW0wzos22Tk=;
 b=4wlD1zduDeTBXESBLBymleGHuIxokzxBO0jVkQD5PS0iBEtoZT6tISfbWpizA6tfxipEVHtW3
 Ye3k1WlGF2wBQ91LfICkfj1qQmfc9OqEjTn8R5Y60Fo4HpGmiLmXd5o
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Dependencies:
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]

[1] https://lore.kernel.org/all/20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v2:
- Dropped SoC binding patch as it is accepted
- Added ARCH_RZV2H and ARCH_RZT2H helper config symbols
  ARCH_R9A07G076 now selects ARCH_RZT2H
- Added patch to handle RZ/T2H reset registers in the second bank
- Dropped the CLK_REG_LAYOUT_RZ_T2N layout and mstpcr_for_rzt2n[]; reuse
  the RZ/T2H layout and mstpcr_for_rzt2h[]
- Added the tck clock to the clock-ID header, CPG driver and DTSI
- Renamed CR52 clock macros to R9A07G076_CLK_CR52C{0,1}
- Added *_clk suffix for external clock labels in the DTSI and DTS
- Serial node now uses the fallback compatible
- Updated commit descriptions and collected tags
- Link to v1: https://lore.kernel.org/r/20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com

---
Biju Das (9):
      soc: renesas: Introduce ARCH_RZV2H helper config symbol
      soc: renesas: Introduce ARCH_RZT2H helper config symbol
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  36 ++++-
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 124 +++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 153 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  65 ++++++---
 drivers/clk/renesas/renesas-cpg-mssr.h             |   1 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |  29 +++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 14 files changed, 609 insertions(+), 132 deletions(-)
---
base-commit: 4c91ce6673f337919bd8270f69a806216b4b46b4
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

