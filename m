Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790004;
	b=0YDuRoFqqfTuLpAkrxoqil58kJMC7Y8U3O+QvE8QSAxg5d1AdotsVGTv9oRDxH+2x/WE
	 c8q2Pf3jjZTZvPfW6tcqXW8rT5dRm6ZYLEPs5d4xmnNb5VH4xuYvDwoHbRrqxCV/+Z/qk
	 oFppgOUNF4kYRNJ4/7pcR2X/R4hOLw+07qrr3uUyIBJOdxyLLHbUKYAIm+3g7E56epU4T
	 ozINqWaeoym4BF2+Mbe3sud1XeWQu5+EiI6o9dgt/nciD3qbFOZqoFGmoMBm3jDRiT6CB
	 PvEdO6xU6MpdGopagIzb6s22K1V6haD5QAeBeTiLO6QmFpw83HtaLDc8AAl8X5UesUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
	b=bRkzwlBszmCbEb25elRZnlS/2MqbQnHh7HOSo2gGT7c5ShY78jNL1u3aYjfetOODcsxF
	 s0rGtik8t4ToA80HICt5oUidS0LCwxMMLbiqtpwFeLEgiOA8uj8Xan1FwQ870dDI901BI
	 g9jw4gnoVSg9epgwpcQCHTZDLKpucpV69fW3D/sEUe5LX1qJfttIQQS8J2ELlHedJGKRF
	 I+9uqfbSzNGzdE8E2Xh2GAcOtrm5LI9faj7rDMF45qV+JozxhErOMn8rrU/RGPqkAJD/f
	 AGLlbqHyy1SNsCBb+84EGVQ7O6ttQtjCqs3Hgr9RwFdr3bnQNQbPhaNjRHbTfzSucMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88621606A332
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 18:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88621606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so3027725e9.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 10:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790003; x=1798394803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=P0Qateq0aRb4S2enVNYOeuKsLuYROYy6ZHybdjwubDijeHS5Sims8GMNbItMrTfvu7
         cfKoNVwS5OWcRXN1wgBd1B2Win0ZSXkCQZK8o4nOwh0o9UvVk/bbWTGZn6IAFJta0iXM
         lvz5G8ukH45jXiS/5tIlZqDf86Xx4WhXpVhDb6kcFJq8wg/fcHVKtyJs5JOeBUYDBDtQ
         Vl3Dv4QyE4ltAVHRjFvjwhTdAsC+FwaJ8oUIUjOdEAqKLGoSnt00Dv+wGhNqi0AfnSvI
         LWnhWUPWNiOIUJYSSSlNGntFDX5CaOtK8f7Q/HEp4tBuXz40jxXQMK5TENy0dI47ZrBg
         zNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790003; x=1798394803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=0MpREwxHayGeJHQOa0rj6/yJCyqyZ9O8vpnkt1M17pF7iuZPNKCkzdLgs07F/Yn52C
         fIzdD5XChrSqo0QCvE0LYlL2EEbpds7UVOQerklNlTkQCSmed+Ph6UZiOmDAlMan3w6b
         PpXi4jxwVFr+Qz0C6wb3Ndz0gjBSNFl5FCwW0VTlP9+DnqmB3i2Xj6AuszjXGa7ibNBc
         pRhKzTqZr7JVXm+kyQpYZvEjuzoBhPYNVYACTyHfNAxOCGusY16Y9fSskOohoGlsdltz
         h11gbbA2C3vXiRIQm5s6UTqMgbU7DZrX7K/Ph+UW+S4V3Yfxf9pBW9mTaCFezRPdZbCJ
         i/Uw==
X-Forwarded-Encrypted: i=1; AL+hErFMHJpFhgvIHJXKgAqgz8qgo5Wu4k54KiQWNwZbm+9tvsy6qRHZ5bIjYQ9jm/yO9wUVWuhtuyg2E54=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdV9jFRu6raReJ++174w0P71MOAan3jk+hsL94N9ZVb15fu0El
	VkQcenrmkuwWDN03qxc3qbvE1yEQEmHQ4wsH8Rl1jkQMndqrWO/AtC1v
X-Gm-Gg: AZFdTZcn8cC4hX/bCTNw7kG3N290eGJJMeRnYHeaytyYRJ/lFe0TLJC791agdOQ6CtU
	boErtOoYC/aijGzZDjaSvBIH9ul8hu3HI6thNMi8E7YpBY+UcIYwpv/0KVZk8/1Jw+C1z2Sjmhv
	yh3+lIGSsHh8r7daEJJFyKCc2k3ufDWD8HBA1yXb3PL8YFH5T3Ab0Ji0fPzvkD6Xvqny10Klhm5
	qG4fdU9ODWejEKx9hEL3R6vRz/nO9LaGxbs4QwrXpOFKDIIUGmVHVFneOfsDI4z2Z7Pp0S8jGbZ
	YkxP93CbhBghvnq8msakHTCCcOmD3cYDFU5ndP2YzHeq6U/Ze0XlYvnlQEkC3gG8BhSjEl/p68V
	YpS1XBhCoqwE+4MQ7Xz6Fo/HOoGHrpYoamwBmQkSbKn644RkVIw2EI38UZOXxRq/Kd/tBoAGaRp
	vwFi9DTnD+zt4Ysr+PZcu1BxqmJ7Bsm+GmbjfLEGmZbH2cyLX6/z8uWhSoIDxtJyKylGeqE+M9H
	/4pzzH4LZPw9npe7xCv51ARLuHtiYayBACAOkdN1yIpV82/204WBKfSZ2FLMRlNYupp/2bvwl5A
	l6LlW6tQ09ysjGE8vxAt2ekwSCOIhnCk+jqw7GP0/tHLXKOJ0voE+MaHuYCGLOtN7fgyMOxetKq
	v+P0VLIZmRc45
X-Received: by 2002:a05:600c:6291:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bdb28a73a8mr83177565e9.19.1797790003033;
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:37 +0000
Subject: [PATCH v3 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261220-t2n_bringup-v3-3-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=1187;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=x1qdRDWdz6lmMTNbh8Uyod6SX6tjKd92YUAtUA4Ib0A=;
 b=JMmokaNN3y3pPhgiJeRAOL8V0ErGg4S8ADcKuujGx92GYIVYxk8ngYE/iRMr4HxjeWXdvRewz
 8Kp63ijW42AC9dog/dtGKXwCM+1Pbv080Weg2zBgsOy6icBTsPcSV+W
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
v3
- No change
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

