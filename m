Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811869;
	b=pl6MT2WL7utgmbAeciZyKbmvBxiFMmaKeNTZ7XIsyqPSaO0OLI2fkmq8t6iKfMXFb/PD
	 Dhxhkttjbx0m3eFvM0GmPl17zCMLOrCKf2YrjnqXQVFafD1F+PFYXwQx0yL+79G/GLYW+
	 bpC4hue6VS1IetaDwGHsMRyaFXOHhfeFFAI4jMKw/NnuqCG+FObBhhAOg26mtl4OEMg3J
	 qKjf73b/1HFhCdtfMUrcRLF+mlUaVOhwE0faADlglOymPhLbJCOUx7T8Ft8wDpNwRnn1A
	 OVM4eFoYPz/dXu565iIxtmYrGlCOCIWwXB25F+ot1Yfly9YiM4qr7m9sTAxiKRWY4zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
	b=J+aBbD9HOl6EjgQdSGIAn5UzknBaiLSZO/xkcFrAMKdIXmWj5CBeZ8kobozkKpgwxmAk
	 1sCt5FzNh8biiBkar/fvhm5SzG3QorRguPtS6N4m3zo5g12psKbZXxdZvKMSx5NtuFrfp
	 o47JcoyhZgm7O6h0ypZPZaeqz9ZZKl0b0v5CVGCh6ElZPjHzqfNlIPuSHIjmvm0HWZXcM
	 mzHALbTtJvL9IHUtgke2ngYoy6qRWo5HqIHb6Jado7GiTKmn1OgSam2i3o0nurD/wVo1K
	 J388pQc6aCKIk+YkafiHe3EuLzAvFAI3wPXMABf42GmDgHoS+/HF364qx8syPDu36Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzEpUNBQ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B3960A2602
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 10:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B3960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzEpUNBQ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so5366825e9.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 02:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811867; x=1797416667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
        b=EzEpUNBQ+JA1MJacbmDdoMeHuU2cYm1l3FCgsh0JZIgrMiAPfHNrfCQk6evUVspaxs
         IzATLG016ceBMur8Ze55NhGOepbE/rofIpzwedEGE8I9jaAeRARANghO2K/FzSaNtXkt
         Y8XYW8LVSdv9x6+tr5C6jQFrjBEupWh3F+IA+S8OF5me7yQQiHvxjGNlnkNYuE4Dc3cb
         w+84UbhBQbWfweUWEUkDVW/4hxS3jL8M4mhC7+hnVuAWX7uEb3MdRSWPtSt/cohdvFQK
         hn3WqqP/KpBIiLaleWvTgPbiPbRgFQ2J8CDozXPmKXE7+LVFFFDgc0X7lbYcSCVs5dzr
         ONiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811867; x=1797416667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
        b=hsKUDCpjugWyRm/fsp9xbFTUBb1otX1MMCtCYtC3tnZZMgPn/vWaYlhNfBgxlzKB7H
         rw42TRSzf1FpTQW/w9RU6wP6hlzxPJLwzrZyRZd0O1ZYFvDt08dRXyXH8F69KUJm9yW5
         H4ha+Yd/5RgAksKVC6XUd4HvCiUMopPRLPyVOjKdGK1VZTQYWi98bQVEBDJDbyZ39aDC
         hVvs21XGdsUD/MTTILWCZoMNGDm30vJNzgGst85evj8UqpcWtxJ3lCgHaQWWA6ayaUQ1
         0Pm4tNqQ+dWHY3wXMp2KEh93zTdpci8LJ6x1px5w4+IrEdH2sPUqd3i/Oj8pbLHx+H7B
         GU5A==
X-Forwarded-Encrypted: i=1; AL+hErEOCn0yCTylWEip/4UU5GJOpoGeukZzaLYxfSlLRGzlxhhI+0n+Wx+gQd8TFtysNsPiO56N+YrguBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z88jp2JMThpXs1K54tZ1VnyotOr9dq2RHRqQU7sm3wwlzdkyvos
	zl2gUt+YXd+F1uiMof2Rg+N49P4a/+9SmmnIFVsyyNT20sNCyCL3uyK5
X-Gm-Gg: AZFdTZcibTkwm+UwxX6gGsh/Q3Xota5EFqTadYcQ1OiPdx/TzhfWSZC9XXUJhHoeniK
	CKX1B8O9dfPTTMvbenF5tDsQ6J1nB0HGStouiZP+D3+SnfhAhFr6nffgYXRdoXhWuCDjzcGTdjp
	l7GLP2inzDR7LLXJOQxb4CJCow2MOj2dyzB2sk9A+my2gkA3Qu3bRgltD3SwGvnaKXVyAOw/jKm
	hIJPvswVAH6/S1jjbXLVnBzNHR7cneIeeSlgYkGx44Cp+REG6zQbeSf5wG88VUhc8wdBBjOG/10
	5HO+v1dO5GJFn7JRvo5rnU95o+IasKYb6ncuBWeJ+sxSpDemgvqSP694TuVhmWvA2BWCKSeoqKP
	JralbTIuAw0axEZNcE72735w7Km/+DiPDsLE8Ol8/mxomGpIXv9FFA06putM4gHxMZJj3Z9k1Fb
	eB/vm2UM7JrqWxAHGajOHrdVQo+v+YUktwpLjP5UzVHmqzINKSv34Qqi0LeMQBhvDEQfLDSf+6i
	i3iSBmTOazqX4Mruw+NEwXr9FA5AKERCOzq0/1lnCWPqo3P/IaWMyXWns/V7idYqRBZXFfU4/E7
	RJB/IciPsaQl76228piQYuaj1yHUf6plCuLxAwmqLDkuDaW4fQfQjmcyOE+50e5zdsZqXeeWAY0
	tIgKTupW5K1+J1JVvf8g+sjqVEEKq
X-Received: by 2002:a05:600c:4e4e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bc0ed2950cmr43080145e9.18.1796811867070;
        Wed, 09 Dec 2026 02:24:27 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:26 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:20 +0100
Subject: [PATCH v4 5/8] of: property: fw_devlink: Follow PWM nexus maps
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-5-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

PWM consumers use of_parse_phandle_with_args_map() to resolve specifiers
through pwm-map properties. fw_devlink instead parses the pwms property
as a direct phandle reference, so it records the nexus node as the
supplier rather than the mapped PWM provider.

A nexus is a translation node, not the PWM provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for pwms so fw_devlink resolves the same
provider as the PWM consumer API. Direct PWM references continue to work
because the map-aware parser returns the original provider when no
pwm-map property is present.

Fixes: e71e46a6f19c ("pwm: Add support for pwm nexus dt bindings")
Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Acked-by: Uwe Kleine-König <ukleinek@kernel.org>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Rename DEFINE_SIMPLE_NEXUS_PROP() to DEFINE_SIMPLE_MAP_PROP()
    (Saravana)
---
 drivers/of/property.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 34609b8339a4..7b1bbc04ec1c 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1331,6 +1331,15 @@ static struct device_node *parse_##fname(struct device_node *np,	  \
 	return parse_prop_cells(np, prop_name, index, name, cells);	  \
 }
 
+#define DEFINE_SIMPLE_MAP_PROP(fname, name, stem)			  \
+static struct device_node *parse_##fname(struct device_node *np,	  \
+					const char *prop_name, int index) \
+{									  \
+	if (strcmp(prop_name, name))					  \
+		return NULL;						  \
+	return parse_map_prop(np, prop_name, index, stem);		  \
+}
+
 /**
  * parse_suffix_prop_cells - Suffix property parsing function for suppliers
  *
@@ -1426,7 +1435,7 @@ DEFINE_SIMPLE_PROP(extcon, "extcon", NULL)
 DEFINE_SIMPLE_PROP(nvmem_cells, "nvmem-cells", "#nvmem-cell-cells")
 DEFINE_SIMPLE_PROP(phys, "phys", "#phy-cells")
 DEFINE_SIMPLE_PROP(wakeup_parent, "wakeup-parent", NULL)
-DEFINE_SIMPLE_PROP(pwms, "pwms", "#pwm-cells")
+DEFINE_SIMPLE_MAP_PROP(pwms, "pwms", "pwm")
 DEFINE_SIMPLE_PROP(resets, "resets", "#reset-cells")
 DEFINE_SIMPLE_PROP(leds, "leds", NULL)
 DEFINE_SIMPLE_PROP(backlight, "backlight", NULL)

-- 
2.43.0

