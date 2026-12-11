Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997539;
	b=BZjBQuue7UijgS6O7eNhOa1QLebZDJvzOJvF9NnmzoJ3maZpDGDXDNtH/QvKkYTcJtpJ
	 iasSEYq5/3AK9DgJt99E9amHmuezO/yvzmdsPH1TFxgkvBv1JYxo5bXhAYoDjkJd1aiF7
	 eykG4frnPEFpBKPyZUFrQpLF44yR+kH4+SyvddXxQ0QTJdESER1CMjSZTCkZPl54QKYsh
	 JMweewejGK0hm4aXmRhN/LAgOjErU+LchBc9y8/Ts6ZKBKizt9KWgVcyKsfYwd3QL4ANQ
	 j6GELR8cwkMyaNYj1OGtBZNjhzGvivGRL5qg+goMRj0+gKHdcg1YzIFAYSnSKp+Gvfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
	b=tuR3R6OPc/2Y8gFv4GiWOMagjGRRoT6M3Hrb5ZxOhaCnE46gE7owiSTRkyuaQozqWUOV
	 0byiNuto0Rx+WqeJlSoJNMH9pUKiLU2ECAqxNWAw0kSZ0tTYx5NWT/5uaN5Kzh+UyXRWv
	 BO0yXmkvq6+7EOaeW4AZTpD4r/Ng0Ahat5jhXPR9z0jD+59Z2f2Ue7FNy5WDy98TMnaQu
	 rjye0U2tt8IDzmyA0tWjwlfotc1nRQTdriit08TDYjJx+TOE0mEOXU2ZtZXkvTyb6dc8v
	 +MhS6/7pAoFqWslCwRwU95ww+vj24O65sYyv5Teg6orHRaVeM8x5eRWIjKzpj62zjBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDxifdrF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C910D606A6B1
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C910D606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDxifdrF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so5378555e9.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997537; x=1797602337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=KDxifdrFD3yyzlG+QeO2voYdmxDpm+h3rQe2AxmhcgT8RU49zro7ztHVbdOJnGXUpA
         QmqnVQyQpLIPjq3fcyyfmLBo1QtW6y97a+8JnZXEOrBkODJgnLQUkuMK8uZ8IaG8FCu4
         iv4ocXaLDO25FeV34BrMvb16Xb6lJ5VfDKN1/hnwrcGHR8DV+eBHK0GKMgVE9MLPtOtN
         ov2x153qFVfXMYapq/iklqHqKsaxtwRT9sjmoff9aH/cZ5dPgtG1e8ZK02f/r+0FGKuM
         e/VTtOnO1lNI45dZJ+pzAA1rzUYHeBboOQV0PI9m3HX9h4m4gQyRSN2WOdgtGT4Ch812
         sj1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997537; x=1797602337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=l+2V8SZNKY/gaQvchAxSR7GUjgD3925/OXl2Dj66pC/jNSWt+cVleGL1pKR/tyv28q
         07f2fjExjkd9yZe0YGW5yK/3c1/mdNFK19BQcDgQoFEqZJ2xj+YWgt48qdKkMnLShmZD
         TxqyTSCwzTYXs/TO+mOGFtXVnR6oOP9nhlvuhUB70R2Zf8QEmMdZllbM3QSbKbHGJxAq
         7BmaW+vW7O+lDApNF6XxU0PLWB0gbkHENr44Rhf7tTcp7ef/DTHoWZjbw+nhUKHqvPwf
         yfHqKhYPjcZM0kTIzGBL1tSwuLYSxitRJwmZWYhXoJgFpz2OqkXSNnoZD6jUHDbJiBcc
         3e/Q==
X-Forwarded-Encrypted: i=1; AL+hErG29zEFlDoM0hHOHEtzOJ6hxokWq07C74vAC39U9Z+ijvyZJYaDs8aRbt0v4+31qTLSn1oN1PSFpJ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hw907iX+qaRYn0Ij7p0xpY6+vejmhOsKjpqkHo0qJJe8HZLRk
	cx6HbEkVj1gCgbcH3zBuQoKxEU+bo+0fWQES9kXtAnQulzMYmaJr0xZX
X-Gm-Gg: AZFdTZdUh4orKwXg+LPe2+K9giwgRKnEqIb6STQ/UD9VwR9z+MfAlpqUdxsnjGPad67
	zW5vNojqLGrgGJ+CYIO1UJ6AecpnSLcpuZYrsrnT/xbM3Khb5jFS6f3HeBiR9YzvYgujJS0Mcol
	egF+pC3IaGLozy+JIjBJP2MxMFPr+1i1BPxOE31v2rATRwv90VxqdL3sczkULZ1uTdebtmjG+no
	UFBc+/i+kndLvA+SHMszpledtJ1QD7igYtxlgMIUSRsbnD9Uc40K81f63Dh7+GQUz6IWH8f2pnD
	auD4auiUr+NC825m6H9u/r6+j2iDeMeslHePwoHd1NcstZtnQaa4G2uXTqcjhlm1mIBx+2ux6Ca
	PIE3ZE32yUhg1OhDFkQxSAQKU5ZDkf6ubWzcjKIXbRjlAGYBgTm2OCm3kw1mDLLfxAAsIR3+LaT
	3oUAUxl6UXqoQgca5aAzk0RtQ39YX3jPBaxC3nKLZ8nE0KuLK0RNh7ckQtTq5uxo1QYReMS89gv
	PdLKh41FL3zBSs+AkuWYETbsxpDROt/BhaGHTs4ZzTGz7J3XTFHfam3qs9f4WW5R+OZ88GyQfVB
	jyI9rZazoQvgqVmDsvEJ+iBxzOR9buVR4qK9KdJF5tWQYDGDkC0=
X-Received: by 2002:a05:600c:a110:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc27a0df03mr45785315e9.14.1796997537118;
        Fri, 11 Dec 2026 05:58:57 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 9/9] ARM: multi_v7_defconfig: Enable MStar/SigmaStar Armv7 SoCs
Date: Fri, 11 Dec 2026 14:58:37 +0100
Message-ID: <20261211135837.1216279-10-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

Enable the MStar/SigmaStar Armv7 SoCs, like the SSD202D. Mainline
supports several boards with them, like the BreadBee, the M5Stack
UnitV2, the Miyoo Mini and the Wireless Tag IDO-SBC2D06-V1B.

ARCH_MSTARV7 selects the interrupt controller and the MPLL clock
drivers, and the CPU PLL, GPIO and RTC drivers default to it. Also
enable the watchdog driver, which has no default.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01cb..9f7c442a082d9 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -72,6 +72,7 @@ CONFIG_ARCH_MILBEAUT_M10V=y
 CONFIG_ARCH_MMP=y
 CONFIG_MACH_MMP2_DT=y
 CONFIG_MACH_MMP3_DT=y
+CONFIG_ARCH_MSTARV7=y
 CONFIG_ARCH_MVEBU=y
 CONFIG_MACH_ARMADA_370=y
 CONFIG_MACH_ARMADA_375=y
@@ -586,6 +587,7 @@ CONFIG_RENESAS_RZAWDT=m
 CONFIG_RENESAS_RZN1WDT=m
 CONFIG_STPMIC1_WATCHDOG=y
 CONFIG_PM8916_WATCHDOG=m
+CONFIG_MSC313E_WATCHDOG=y
 CONFIG_BCM47XX_WDT=y
 CONFIG_BCM2835_WDT=y
 CONFIG_BCM_KONA_WDT=y
-- 
2.53.0

