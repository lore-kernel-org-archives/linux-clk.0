Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161116;
	b=tn7MypMTKeIuyzVIpkP5pPEXucWioAKyAuluhNVBdyO2iQMuethBWa3cXWpzjpEbkSzI
	 xM4jX7mi5F0hSZVd0jNhAnflpGFIfMgImUzdU8q4szLUIEL9yB0ms63fqRZY9YwkwGLVi
	 8egQ2RfYRCMr2aBL9kfLE3umVp54oXtGJx4oGZ0r+Vb59nwQfbO7XNtUiPteQuEQ2skZv
	 ttCg+NkZrlqMJEEmfS4iP0gm42LVIxnK3jshfYzXKVLqealhFaFtdN6Z+WMM4VSU7yjju
	 QIzzcN9jVVG4LLhoTEJFArnTvxD/E4GHDf0UXC9AQ+uj/Hdwz+Z6aeFE051cTXgWlYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161116;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
	b=dvH6MiaG2baNc8A17NKS16A2oApFqcHzjj4WnEM1WazG9SWYob1PFgJGeykgRLj/z36t
	 BBgJl/ePObVwnddlF5IRaAYrHTqfGixNw+z1j79uRJnj0FeGJYHIFLHMNGJn8KSdlYvqR
	 tNar7y+ULY7XFAqRZPAy+1xf0AkGY0N0JuJtl+s2Khcwa3SSCy2oa0u9R7WwMw8julmVA
	 uZMH/7/g7/0X10KbV2r/KddkhEsu28ripJ+hUBLiXVNoVWykVNaSI2w5J5pcGR2+EJBNK
	 GHVY2Tbi9aTCsH3siaQtzhoZKpFdXHDWo2f+IWRoCX3dPFHeP5x+I/W9XKtjoIhK0Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E991606A6B9
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E991606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so1763047f8f.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
        b=ym5Sfx6gHygIKpLdl1byiN5KifleKdsgzq+aO0/W17eWCCyUxrXujI1T/2+14CY/5K
         W/71gFFcRc5p1hsh2Q0R1jVzTBOIgCs5Joic2Zp7vU3eKVnV4d1SUly6ohk7bhOekMlQ
         f84LC32kjsV/kW7ffmGY5TJRTzTqMkGWNy3cyJzLKcpoFNZjaeP0SHU6t0S4X76RG1bv
         3ODcjuy0lvWNcIf3nQ2wMUBpBrTHbBRDy3mVbpeUsgGczXe7F2Jn4Dj6Ja/C4r8QeLR+
         9CXDqYgUGYkbfCaPj9bi6f9PsjifVJ0szJ64UZcqHUGozD3rmqXNl/XyRG3gmVDGNQjy
         bnzg==
X-Forwarded-Encrypted: i=1; AL+hErHcK50ixgbFsf9y7z402s3T/ehLKt30Yjw6C8csBE/yUWVSoueE3dLoO9CKJ145xFLrRcY0nB8HZ7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv734salTTEycTCpgF/vUrLuwYxvhAuuwPXup50JA1nEKEgRBU
	oLQ06LBPvEpiKgabuaLR3LATINtnm93CGdqT9N0Cw39Ai0F/ZSPpkcfO
X-Gm-Gg: AZFdTZf28fZ/99d4Vc34YonX3zHUuUa8tj8hVbFemVu1NPi6+wvdi5obuDRJflo+g1o
	t28IJH0sUaiyK8QVvqoib1nhbaVSBLINFd7n9kHZoyL8tTXJKFtGFDLiO5/dogKKYUz1384Wegh
	8StvIA6+zFX7HDC3ZOV2v9PSQfejpbqtLBSjVehg30bXnGfomb1qvTJzp4DQZJwQqgLfofYkjuS
	n5R5YNKMSN3t4L80ElycA1+e8dG4EXpuWHdNStJUFS/vEz7mE9FUOJ+nVlPe3/uX18bx/0fkoni
	ogZNZ8+XwROsSdc+LAg9iQcDKVP9unQFjIMTwlNP/QyiAzEmJ3ImB14YrLnJ4jtS3eZ2yPcyA8M
	p0xzcA2zlXwbGIJeaypRs0VO+kjbRIJ4aLWnCOhWquqe5n1j5etICXC/4XtmDwjnRh5DXR9/eeo
	cTdnicIViFXxHU24O5yn6+I/I/vAUfQyWpTxWZtU/ISgxEmnFRFDZmeLYwY/j0OG1SAV2qKLyeu
	17pluuZFPlu4PgX6wm9xcXgX2ts5V2KCw3oFEA46B31TiSXQt82F0Y81cKiBradSz7LD6WxM3o5
	m4KeY9H3JTvm1H2bsR2bq9x+kV1kjKSrFxg3uq79hRXewiRnIs15d06SOwGBeRBZJZ1m1V/TU3P
	cm26TGuLKRVafzbbS/xqSZMrI
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4e55532f2a1mr5186740f8f.1.1797161114622;
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 13 Dec 2026 11:25:03 +0000
Message-ID: <20261213112510.961141-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

The power domain of the controller can be switched off in system
suspend, so the controller state is lost. Reset the controller on
resume instead of trying to restore that state.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..15725e5e8322 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1

