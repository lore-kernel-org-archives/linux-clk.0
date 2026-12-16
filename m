Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412891;
	b=RYuyK26eQzypGYYFqWYwwj+FA0z3Fyf/riXvx2XAMnRa6l4BT1C1AOXK5obNmqU1K19/
	 fkBsxouXUE3VxkbtN378sSg/BNeI2t/8RogbC5cCXfAjuNZKUWQTwa56DKDN8drUAdn44
	 1lX2NLfASj7WDByYoGpNIZzskqMyfcDK6Vm6D4aOQ42JQ38dCA3RihTf8xv2GiudCM/lD
	 MhbHfThYa8OoE8Mk/EcCuoeVWCrDMtgaux6JYsVVE8psX9S0H3DD/R5lsaBIhzfgyTL8h
	 UuCZz6NsKaVgrFm5e78GjfZpz7hkx+NgP85U1DMz7z2P0BLq+1JaeHq9XJkc2x0OSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
	b=NDipVKmg2oDvzixBydYydtxW+B7x6zInW/NoOlASo3KXRs65aHfqgZfqnftYhMnIohuU
	 KkNszEUaBdzB5eDIAKUwO69/uxJuze+1CpueVdGVYbZ25dTyvpapH5UxLH6fv8TpCB+Yv
	 ElNPMdmhHno/r10bfPKr+jF4e+fKHt94j89KcndhJueaScHkG+RZ958Ds7W8CAKcy9gnS
	 eysXPFzwNwCKCITWPWSoVY0Zir5nMrIFBsvUp4xv9qg5vQJk51NtxUdTCTpqiMtKbJGlb
	 Mcfuz/svAHzJUHNddvfdenBKYT1V7QNAxQ420mmu8QP+0PnglsZISk1aZm80ZJwesuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWcIdwFn;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075CA606A31F
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWcIdwFn
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1047425f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412889; x=1798017689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=ZWcIdwFnT4elqWovrvsnRVrMQ2geMA1tXMQ2+ooCrWpWZcWUgc3e6oC4zH4TksRBVb
         TlgyVJL1UANc+syl99tEC/icwXYcX+id8J/w+T4AHzVxEUgsY+g5q22ROubeaH5OAci1
         Kh4mjsci2GonEQ9h5/jnYM5CWc2DnS9cvwJ05FPWtWfFMgX/5BKCmWomIqtoh+yQ1dKb
         VyQJ8FgO/poDJ8UZgbgcrKi3Km5FTgN/B3LveheXIGVK2jNbpc9gWv9NCR2E2e80jz3X
         IMgO/71ghl/Dyj4o7nOMcneAEvXi2j/4UN5nBi1/KBYgUf/ja+dDoMpOGaF+GJ99TLNI
         OOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412889; x=1798017689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=aIww3r1z6ZHmKkBPFIHRYRLUkVaxOwCYR1+wsYDmsQ9AUs9hMejvtPH4d7kxdZwdl3
         T+Z8t4rEcgJx3MReJsZs6x4+5+ojea4HWGbthY/SgeHgLMlKCwT0gJxO88q7M5sFphrh
         HR7/uhE3i/2IlLU1vDX3JEIoTdiT/uw6kaMbyqbeRECyeFSsjJQh4xtDFJV/ZyL3MT2z
         TDJtID/yM6e4ESPwQEf6BHQhiINh1vDXRCdMjRqm0BZBh1acl/mXBqhX1DLype4l5k6O
         hxM+omV5zG1trITyj8pExJXXtdYlPwr9b5jvHgGgDV6sp8VNEEQVNPscFdMqDRN/PwC9
         vz2Q==
X-Forwarded-Encrypted: i=1; AL+hErEsmWBpMS3GBgXaqX33J2HYWaKXnhbXwYw7h8i7/mDGQ1POGshxJ4hn06YdYlUzRrUtRrldMXPBxYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGopMz1KlLPFzJLTriGeWytkJrml+I6ZFUumj6lREh7R/5SDYGP
	Vn4MW1XZO1vLWvD7pOIMz6OJbUX7CZk0Z97q4U+Irg2Y1SJ26UcrpT5e
X-Gm-Gg: AZFdTZeuHccuQ9+ksIng1JnGB/mN1REz59990OVMewPKIQi4Z3rfoESquQ7W1PQmnAK
	DibNAL6cTArKngbedHoXdqGezF613GRy8thy8lbSru+CcAdWcfThHWhsOAtQNVPrAMTKcjs5J6r
	cqLUnEQkHQlNUSKKfKm2L5CJcI4wb2fFg7or88jL7vo8OTIr4/sM9jB9NGTVjeoXg3rqMzxZ2Ry
	eMABJ4hLeC9uinfP4rtVvjvZSexHbS2Gmh3Wn/GgIcom2qXmLqyUMKQFRTuzR9VDMOyKWl7GxY4
	FD/WfoL729oh06zHFQf5YAiXd1U1lFsAHiC5zGiQLITto0oid4pfILFampzSsyX7khkUfESenHg
	pwvirAgFPIvWvmFCYyyEzvwvU3xal6GzeDMguVIfMx/Du9kJnulmar9YaEe+7XCOSGVUTzv0psh
	Te09UBkNdYPZpVwPuxq9nUm9JFfMMU/vUn1tQiw+c2vDOea4qn0ZVh2F0F0ra8ZY12w69+PlLgd
	goXkad8teVhn8bg3NscSvMM5jCKXy41FYxyreiGVFWiEjqmPpcbE6WB3ObBTtDyrBA1Xz+9ufkL
	8UuKTMvrP3KdlZlPXfqhV0WwnmGKHlylTrsTlYZ2pjm/Vr7oTard4FreKlKjKKfqsKSp0wAB4oW
	Usqp7W2w/HXYUUPISi6f0
X-Received: by 2002:a05:6000:2405:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ea5cbc8dbbmr3325373f8f.45.1797412889341;
        Wed, 16 Dec 2026 01:21:29 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] Add the SigmaStar SSD20xD clock generator
Date: Wed, 16 Dec 2026 10:21:25 +0100
Message-ID: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds the clock generator (CLKGEN) of the SigmaStar SSD201
and SSD202D: the binding with its clock ID header, then the driver. The
driver includes the new header, so both patches should go through the
clk tree.

v2 addresses Uwe's review of v1 [1]. It also adds the clock of the
memory-mapped window of the SPI flash controller, which the SigmaStar
QSPI driver [2] uses. The compatible still names the SSD20xD family,
like the gpio, timer and qspi bindings of the same SoCs; the commit
message of patch 1 explains why.

I tested v2 on a Purple Pi R1 (SSD202D), with the UARTs and the QSPI
controller taking their clocks from CLKGEN and without
clk_ignore_unused. The console keeps working after the unused clocks are
disabled, the unused gates are turned off, and the window clock is
enabled with bit 5 set even after I clear it from U-Boot. The QSPI
driver reads the SPI NAND through the window, and UBI attaches to the
rootfs partition with no corrupted blocks.

The DTS changes that use the block will be sent separately.

[1] https://lore.kernel.org/r/20261211153336.1657776-2-angelo.compagnucci@gmail.com
[2] https://lore.kernel.org/r/20261211204902.2497797-2-angelo.compagnucci@gmail.com

Angelo Compagnucci (2):
  dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
  clk: mstar: Add SigmaStar SSD20xD CLKGEN driver

 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  |  80 +++++++
 MAINTAINERS                                   |   2 +
 drivers/clk/mstar/Kconfig                     |  11 +
 drivers/clk/mstar/Makefile                    |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c        | 222 ++++++++++++++++++
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  |  22 ++
 6 files changed, 338 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.53.0

