Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811871;
	b=Em0oy8BfCZ/lHzqU+z4XC080z0zUYxANnPQaPGuxb4fHL/gpeO27bZRmVci8ie/rv9L9
	 8d3mgxwrBR9TS833DHG7KVFerk3/IAoU42soYaWdFM35kMIsbGH4Wxybtqqgn0uf9t/0o
	 r5F4jTQtI183p1aIRqFmaCEl52dwJ2zhRcFu5glRBGeGODC9jr9xYW1jZK6nTQhCcOYdM
	 ZCl1xR4YXkF9pyn88biPVpAqMFS8nTjArsJVnAuvuaSC8HTGesDhyHa5OZ7WLAjUUvD05
	 /kX+eKDdvqdWGROCFETFbMXNwANTCsOTKVU7c5/+tfu94YOmeP4Bq62H56ULZcXeyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
	b=Eugi5zRGb0wjur2hbOTLAtccABxh46k8/P/43wTfMq6WuifSxT/qhr9q8oOnQBN1Gpv2
	 XCvZ9G+03E2lZtj71f9FxaqHXp8qOymJKw0YuH6EvWlmuvmr1/2K2/ZKxArMTk3Sug+VA
	 p3+RG7p2Tanf5kDNhj4XQ7CzgwYMyzzcvlpB9jVoXJ4gwmhBGs0NUFXTCfeca9pqjtz68
	 4k6F6PeCebikU9I8zkzQpncP/GiLaCAJS1lK8938zQlHniEffqhNAJK/i0VTExZ6gAFi2
	 seGAJ5ZB2/6sXdq6hmjOMT6BZ5WpUwKSNNur84wnN6azfAe+JJ+IHlYdhbUZPGe/fkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA45260A2625
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 10:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA45260A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so532484f8f.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 02:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811869; x=1797416669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=Cy0tv9VlkCBt5pIqw3wjmV22Ik9zSp2WZYXVImb9jvKIthrXjLOuZsx+N39yDTP9kF
         ZgAAtEJy7qQ9uY3Q/VDpUvF7wOF81BDaPLpudNZ1yCCsaCeo/PgiwnBxsthvI4ESDUHl
         a4wOlosgTXKnrSaWbYKRnvKCjxz6J6WkXdCRUfUG7kcLcJxC4D47GZS+FpEFlWlmY3fQ
         J/yhxQGqDOtL8PLM/mjyapxbSo6LLa1iP61p23HBMPtWIVVo8+tY4dTNaXBpCZ2SvVvN
         YNQexVQEgKeNz+LqPdBq+d5JxWCboyr+PljajY6qQYFOz55TOrTMb1UTChQyQEmHXoY6
         acDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811869; x=1797416669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=ZFVhj6xaD4nwLT7Nwfz1vqkwrmiOCa1whf8eS3Af8XZcwS1eV2tebj8veNeQr2rqKd
         AyhXlFGwFBxvAv5o0K6W+lU2XIbntZ13Zozk0TC8eBxaJdX1njIGnfTI3DLAKkrLtla4
         IMdELIFARpsxzURjwA3JJ1+fAk4s+jqjgR02CIf8sA2+C+jbRvTuTS4pLEq9szUApO5S
         tKm+e7ghk4zPX6e25u4EmR82yRqJd/LD3g5uzym9P0u7TnEandkb2XhBn5ol/CBVCTNu
         sWfy+/Y9LyRZt9uZC32C0MsymF1iENGl8UdtyvbyVU4nBYjG3Z1Aq2Sp0uAubS844Q+G
         wA8A==
X-Forwarded-Encrypted: i=1; AL+hErETl+rh7z4ygPpCsn97nljELjqzo9Vroc1aZyHzXVggUcmrFeDP/zXkBuk2IwfG3pA4Y7NJs2dogrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvJOTjTF91ah13mySd40QFs4U7fmt/VOwms6dEdVfV0ocJeqWo
	57wdnMod1XFdlSwLOj/NH3D9gRGszyNY/L0WU+tqhq+M2N7AWSir6adc
X-Gm-Gg: AZFdTZeE+e8IC7jCEvdoHc80kvp0DLvoCutHimCX0QvaIjn61xM0KaomVGd0lH/LFIM
	ROPso9ylSFdgVIzg+uqDqZ5GZG14x+IB2cdZc8RJ2984XM83aSurr10P+meuVpsUO1urJ7y+s99
	F58/wSlHgbQpIzGTBYRZG0OLStcObdlT0HUhVPDML/Usm2oxa7PvgXKkDYGjtohC/+hUV+BdGk4
	KqkecEvJKfdbVeK+BnD8SKjlIBoK4jIOpV9iVDrCYypsef2c1rDhQHt+2ES6OkAjwo4fyoo+Igg
	FS7ISm+hvjk6x3UfcbGgS2yXyUuMvjflkXaqPfPjOhXNCfWpoVzm3YnD7Wxuv39G+4CPWBroC27
	jvmoxwj/9w9TyEMswFChgllTzxB5auuKFYO0loe1Yq2SLyItMMxRbEnp/BN9+0k0aimgZdwjqdN
	gfgVNUbdiF2i5ncfvIkq48A0DO0cQca/bNNjvYBOcOJrvwyeuG7hSwvp4OFFuABoJcZOg02K8hb
	LhXdMgNBmsqIy/8dsAaMM5mdXHWqAPb9VZfEvJwILBQ2RmrXF63HvpNQhNjmNlarkTsl1rMDZ4n
	AwOukMmNK1d2wW5uaY7JMVjF7Rfyi34J5nI8BNgCLI4PpHZIE/lzgxmr7esVR0eb63mHjfn1T0v
	km9CocgyUOdMda3vgOjjyASK4knhrWOM/8+c=
X-Received: by 2002:adf:e8c8:0:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4e04b2b637fmr3064164f8f.48.1796811869162;
        Wed, 09 Dec 2026 02:24:29 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:28 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:22 +0100
Subject: [PATCH v4 7/8] of: property: fw_devlink: Follow clock nexus maps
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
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

Clock consumers use of_parse_phandle_with_args_map() to resolve
specifiers through clock-map properties. fw_devlink instead parses the
clocks property as a direct phandle reference, so it records the nexus
node as the supplier rather than the mapped clock provider.

A nexus is a translation node, not the clock provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for clocks so fw_devlink resolves the same
provider as the clock consumer API. Direct clock references continue to
work because the map-aware parser returns the original provider when no
clock-map property is present.

Fixes: aacc54c67869 ("clk: Add support for clock nexus dt bindings")
Link: https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Use DEFINE_SIMPLE_MAP_PROP() (Saravana)
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 7b1bbc04ec1c..ce7c914a8344 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1422,7 +1422,7 @@ struct supplier_bindings {
 	u8 fwlink_flags;
 };
 
-DEFINE_SIMPLE_PROP(clocks, "clocks", "#clock-cells")
+DEFINE_SIMPLE_MAP_PROP(clocks, "clocks", "clock")
 DEFINE_SIMPLE_PROP(interconnects, "interconnects", "#interconnect-cells")
 DEFINE_SIMPLE_PROP(iommus, "iommus", "#iommu-cells")
 DEFINE_SIMPLE_PROP(mboxes, "mboxes", "#mbox-cells")

-- 
2.43.0

