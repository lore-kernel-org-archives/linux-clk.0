Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886743;
	b=ghwS0olhh+bysawF09PQmoszpQJijCoDm/R4D7nfqWC+RqgDGLm8c7dwaTlaK3oBKWLe
	 T0oapupP2i0FsfWpfPUN4yYzAgObFWX2j3n0eiykQbFGtc32BKFiM0Jdq6ljoPgDNaZ7T
	 kIAxFbRs2p6c7sDySfh1mhtBLOXysz27GxGYhxIoatKyq7mEh+Yn6JiIKgEncg07UVfEb
	 fPzdO5VDLD5xTLxiZBOC8fpRyK+HIgB6xYuvAH3zsxufw4VllLxPw1qgh0g0PD9QRC+eG
	 2adRHKrA3qgwsQ9JFqa4vxZp+sHBzO6+rw6iTUkebUzdakKCxNWnSMaEB82xhHYbrqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+cEQSf8wCOUXMhLLEyW//BYYCFSXBP+iX29CyzdvAFs=;
	b=jUjWRwNMl/4I/OgH9fJwxaTpSg+oYZLWo+ViQc5WbA9d2mF0yIJUHhCkieN+cWjiaVrS
	 zjYrZhALKkwKzpTxsGcxgPuwfA685nGFrjA6YJYoibu2ElhEivv750kL0h4PyOETTfmXA
	 xys/Bxm3YtTdJesEwaR5oUK3+MSC0QgwbKe5+Pv7NiRMTxNIJj4FpgQvL8c+sAE/Z/vHB
	 H/jBefNj8CnEeGXKiI0kbzksGTAP77Tertbwz8P/qm+fhmYZKx9zSaPuSqMZ3hx4gwPML
	 XcWD40ZEHgVR1fc5VfMwCTxkh6aAixTfqst0dVloyGXoytu3YQYuPnB6alAxxqIEueA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvjc3RPN;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D19A606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 07:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D19A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvjc3RPN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so8763905e9.1
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 23:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886742; x=1797491542; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+cEQSf8wCOUXMhLLEyW//BYYCFSXBP+iX29CyzdvAFs=;
        b=Nvjc3RPNWU0JLYnctr1HcS0vma9APjOUIeGuAhG02igL3i3lW9o6P7s9PHJK8fMtJE
         QmRC1IAGulOoUutRFiQr0F1VRByvBDm86+rNcW+XC/Ro8o9m1RZR1zJLyAXiuVzF0gBO
         HZZ/cOqN54LlMuE2XDFdoxGVpUofGbFkU3Y3nicl8y9CrZmNuLkgdiByydER504Yu8S1
         VqLthcXM7tPQIzKgcy8AI8VK0zSIWu9kzQ92luEUa76U2O+OWi+4rqDWFJ8sVU/bYv23
         0J/+CkUiar83fj40MGT2DKSGWRnxatBfUdnpw+iyeV1OP2O0kWCLrICEoxZ3AAK6OYea
         RyWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886742; x=1797491542;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+cEQSf8wCOUXMhLLEyW//BYYCFSXBP+iX29CyzdvAFs=;
        b=E64tTzIZMfrxl9gA21cG47J7tPKdbL8s2aQF/pjRBLuVVU0lFadEDR0ctxf38CjwS5
         VaeG6uLOPDOKekZ5Ek8Bk7HP+xocg0l0dqF8ZBoeQcQSKSt9ANddIFbFL9uXxUaPaPUH
         dTdVe5+BqL7vdrZn9gNnlBS6Bc24BzAprw2Ul3Fd57SzReEe3lPOC05f7lAxYSZQVBB9
         m8aEE8IX/4JvP4sCo0MWL5vCjNwy+Qy+sXEfxUFasn24gAH4m7omdQXJEzUIvZFT/3oP
         I4BEs3H5XYb+y0DYer0Z5uZ8kI+9PjDan8niiQJRl0WGTkTAQtxRGWAysRtjEULxi5YD
         7hUA==
X-Gm-Message-State: APuU4Z+kd6UwvOWYZWiFZ9RALIhzRUReOazfEEdmvwpmyA+bMvXrIhA5
	nwuuylAPe1zQeM0Y7ovUM3UAQ2JNvhXgB/DMjIpH674cDxWymjRnYC3A
X-Gm-Gg: AZFdTZePaTW69/Ij+Cjs7l2FQPth48KAhgJLH4a6sc66RotCZ3zz+OtJxccbkuS+5Qe
	2rKRQcdWuropmylIpFGd20r8Gl/0FXp3Yqu/o6ldeOnfQE7a46FgSUbhONJnbSkHyBTRQHsoV4A
	8kzo/IebFcGkJjK7l52Ll33mK/i538yQ2ZgWOK+Nq23HaT6viPBTy1U0Rmd0BsN3vTBaZtAu8fm
	/AZ51nnHcHrgEp+tMG7+lEs0j0ZCkXUqwDFzQPWdJjUavfXO3/2hBmZo8uG/guwJrRUtg/bdj7F
	xmXwkTZKIEHkbZlxzEOkSl+4fBHKs/94XdZfVUWTW6BvQncqh+Qj+Wavc7up8KvLQVWoPloLzAF
	l+iFlOeR5wWe8RCViFhsEhlQEZmxA97UDWIlGtIktK58tjxueNG58tp5BGT/4Drk+ZASR0zp8x4
	tEJvuxXXDL/vck0taLO7wS50/vTzbU5ZAR/h3eaepYVcRYcPst6miFIUtFMfCsbMglNLRnQlyPy
	LM4MjuhijPdL0P3vXfZpk8Ivr5AjKlpX4pzY8Vxx/rNIdLxAiqGBWqWd1+bSWlegatw+KKT67n6
	zwf7lTpTvxktAUFjGx1lGw51+F9wwIIvxfIVRQth9a/AakcGPp9fTeDY8fYVF+Zt
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr92457835e9.16.1796886741820;
        Wed, 09 Dec 2026 23:12:21 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:21 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/4] Add Ethernet (GMAC1) support for RZ/T2N
Date: Thu, 10 Dec 2026 07:12:19 +0000
Message-Id: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIANNQGmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3dSSjPgSozxdk0RzQ+MUMwMgTFYCqi4oSk3LrACbFB1bWwsA/ws
 IoFkAAAA=
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=4045;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=iblt9+8FOWacC8R0qd9xAB+bgaKzLaiYXUgVR2q6bvs=;
 b=g/JtrcCvlwh6EpL4MMetujm0DBGThNQGXxt6u9cbxDPCyXAcu6H+7k2wCRobBa/uWhMNjI3IS
 Lk1CdxlrtdqDs1Bq3ijCalX5wf8Xq3ZHixxHPiqklpD9h9Q8KxDVKLd
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds Ethernet support for the Renesas RZ/T2N (R9A07G076) SoC
and enables it on the RZ/T2N EVK.

The RZ/T2N integrates three GMAC interfaces based on the Synopsys
DesignWare MAC (version 5.20), the same IP as found on the RZ/T2H
(R9A09G077) SoC. Only GMAC1 is added for now, to enable booting with an
NFS root filesystem on the RZ/T2N EVK, relying on the MIIC converter
(mode 0x0) and pin control settings configured by the bootloader.

Patches:
 - Patch 1 adds the Ethernet core clock IDs (ETCLKA-ETCLKE) to the
   clock DT bindings.
 - Patch 2 adds the GMAC1 core (ETCLKB) and module clocks.
 - Patch 3 adds the GMAC1 node to the SoC DTSI.
 - Patch 4 enables Ethernet on the RZ/T2N EVK.

This series is based on the GBETH binding patch [1] and the RZ/T2N
initial support series (SoC, clock, serial and EVK DTS patches) [2].

[1] https://lore.kernel.org/all/20261210064339.8476-1-biju.das.au@gmail.com/
[2] https://lore.kernel.org/all/20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com/

To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Geert Uytterhoeven <geert+renesas@glider.be>
To: Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Logs:
root@rzt2n-dev:~# uname -a
Linux rzt2n-dev 7.4.0-rc6-next-20261209-gb973a0baa5d6 #122 SMP PREEMPT_DYNAMIC Thu Dec 10 06:59:52 GMT 2026 aarch64 GNU/Linux
root@rzt2n-dev:~# cat /proc/interrupts
            CPU0       CPU1
  11:       5903       4505  GICv3      27 Level     arch_timer
  14:          0          0  GICv3     501 Level     80005400.serial:rx err
  15:         32          0  GICv3     502 Edge      80005400.serial:rx full
  16:        882          0  GICv3     503 Edge      80005400.serial:tx empty
  17:        188          0  GICv3     504 Level     80005400.serial:tx end
  18:      49313          0  GICv3     419 Level     eth0
  19:          0          0  GICv3     421 Level     eth0
IPI0:       1448       3051  Rescheduling interrupts
IPI1:       3129       7190  Function call interrupts
IPI2:          0          0  CPU stop interrupts
IPI3:          0          0  CPU stop NMIs
IPI4:          0          0  Timer broadcast interrupts
IPI5:        265        118  IRQ work interrupts
IPI6:          0          0  CPU backtrace interrupts
IPI7:          0          0  KGDB roundup interrupts
 Err:          0
root@rzt2n-dev:~# cat /proc/cpuinfo
processor       : 0
BogoMIPS        : 50.00
Features        : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
CPU implementer : 0x41
CPU architecture: 8
CPU variant     : 0x2
CPU part        : 0xd05
CPU revision    : 0

processor       : 1
BogoMIPS        : 50.00
Features        : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
CPU implementer : 0x41
CPU architecture: 8
CPU variant     : 0x2
CPU part        : 0xd05
CPU revision    : 0

---
Biju Das (4):
      dt-bindings: clock: renesas,r9a07g076: Add Ethernet clock IDs
      clk: renesas: r9a07g076: Add GMAC1 core and module clocks
      arm64: dts: renesas: r9a07g076: Add GMAC1 node
      arm64: dts: renesas: rzt2n-evk: Enable Ethernet support

 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 161 +++++++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  14 ++
 drivers/clk/renesas/r9a07g076-cgc-clma.c           |   5 +-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |   5 +
 4 files changed, 184 insertions(+), 1 deletion(-)
---
base-commit: 1d23908a97cb1513e923a8dd397fbadfc365d6e8
change-id: 20261209-eth_t2n-4a713d60606c

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

