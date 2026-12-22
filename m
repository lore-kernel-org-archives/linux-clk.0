Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938938;
	b=JdB5Zlntrx46LGQ3lcUdBjnZIaXNGwwu4Ql0GgiBq1g1AjeAyGkPPRMw30ERnEKdvcsU
	 hYmfwUgjk2RztuO25STMz2Pn0AHM6I+/fvkb7cFzdLRP1wXVrfbyYVx/ZsUycoEInckqk
	 C87Qo5c6ldxHpypvlbLxAtmOg6HO5OkVpMsGovE47zGKg3qgFpHLXHjb5z+WsriVjH5jE
	 tBZBKgj1kGZx7LX+69hlxWKQo6RQ6g4IGse71AgudNUgSvsJgBxt5wwUda8lcGl5vb14r
	 pRJFlaaH416rbl9Pe5La8JXqielB/LXyLY0r3JNpcfKwK70CNyZvOQkkmSjI+RWYCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8xephTE21gO6SSsgPtHn0eC15lObiaqc5bnOkRQxeyM=;
	b=GYyRit5BgFdC9fH7bOogcGdq+Djluez2Hrma0fAtW19eFoOKj5KYXh5gQ29eRCS6oMLE
	 lDsJ7LRx3AyFWEJ6/p5KfzconJZaWNXcOnmZZwb1UGhpZ3UHEbFQF058Qw6CWYGnB7Dnu
	 VRgI4Rxw3xas9D0WUMp0tHh7xdqK6mzPbYvA2ImVE4mCihhqwMy9lZOJWZDbJL1Adho3M
	 TZSwJS3NrTHFhxK9sQi45OdxH473zN5616yU32gbtc6bLQsFKihlIVbQ2bSKW+xbQ/aOF
	 8NBGAs92ugwknwAmRd6Hx6oJ1Yt1SDqsrjlvjqc7sXUA951aFhpQhgH3jAXAnkpVAig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAj06lrz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439F4606A6B1
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439F4606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAj06lrz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso500757f8f.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938936; x=1798543736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xephTE21gO6SSsgPtHn0eC15lObiaqc5bnOkRQxeyM=;
        b=yAj06lrzRkdqbyzpX46ptcrYLbsb+AyDjVnLy/kXJ0AgNRhEpAnZ986h7Lv6RVbDn0
         b4rV3n5QAWOjtwsvO7LdkFArf1YXkREke3kkLwmIWjRqwFjm5dsuyPZlL6ugRM2hixov
         kyRa4jJMmePVH7iMGy0BHUO5OgiryXgUxbM+L1ZLqzD8bKuBzShrSVDZUzXJuG+RASeU
         HCpXxoLFABs8sBfosLWhzuWAlSSteq9xKZtuz0qu1WT3zkKGjpA54I1fA05CuXEuqgRc
         qbfwPxNnGBqTEvovxoWGXedqGJDMChh+B2YfrjFGTkSZT+60aMerENQa5kKR9imMWIu+
         TLfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938936; x=1798543736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xephTE21gO6SSsgPtHn0eC15lObiaqc5bnOkRQxeyM=;
        b=VqJXQtiExoXlz8USnVTu/aCo9hvAURLnCW3T2pF44bzWABJCZ2onlTb7GmtGwfc2mn
         PsNufxHpx5fzFbkQ7fn/QjxyMLrveubV85iTmGWqcXhAsd+ys0poYCOFIjheyR9Ufnf1
         jLw8ZMdZdaaGhfKyJX3PnPJJJZ+hbNoAJSZMmfyRW3UL973XKkMz3bSn3iFvxXANSqbo
         JpmP3o5n8w6HleaukOIE0gUtzkr2KYo5HyC/YSgv20C1JHPEtUfwzunYcjhGz59lgnP5
         vW+bT+cRZqS1owraK0wH9j5ITwU+sM2gF0o+wPcJ7bLUyKjlzjANKnOm6awHcOYsw5UJ
         YoRw==
X-Forwarded-Encrypted: i=1; AL+hErGDgS7ZJUmcmzroYlAjbNw9D73BnedDHHZce6VdzvuwZKTvZ4GjVU/m2RSAMUMrzT3TyZxjwYsNlkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaaC9ciSy3RURSv7LqluJqnNymnf2hsf9uFuRvrc9r5BxTZoVH
	SUQOJvdWqs3qs5RvYig3D8RE9Mjjw2bnIkfTkiVj2KTzergdaYOSYy7Z
X-Gm-Gg: AZFdTZetlqHIuVtoxkctI6yUj+x/kL9mODPZPUlLXSvm9mbZgpjrXOPuEjY6U8Bw/B+
	TjEQ3gh4VnR0S1CVEp60p29WG7whqTD43nGBXoAXBoaqd34M1KxZDPLs2gpNoBPrkUEGfi6pKsq
	//gULjKl2lyq9C+jPTC1RCX6pK8qoSlRBXKeyMGKuT+3ApXlGm/Md/Pgtkrkq3doh4sg6ykdYBh
	FTI2Ca/mUbf9w9Z9wvPzVwanN0gSYKVoInJpnLKfc4FjHDgDLl9VXrHCLRlzwqIw+xCn9vf5u0i
	AzUBfizqctO8nY6QzhqgEJFkrwqvR7LhiRKXxqP+6qm8LEtTurAj+d9/6e0sFu6HBYqIqarItcs
	3CsZTOeYL7WhZPmdpVKIKggIwardAzxFRTV2Oo2LCwOyrWFVAjJ+KzcLY02U0xFZLHhIXb55zye
	y9mt5mDDi+dfBbv/+nqffZ9gpz651+ayR0OrETmSTAuNWsGS3isSYSIXua5KECb4iLej1jThjiS
	BWgwZvGJZRM6inkMldhrKcUmCf1gaoqXZyqTyRWm1or4HAmPvrqPAdfYPM5fwTDTyt+WMb3Gp2N
	ZaPJBRzrHWa6HSGPftoe8o+qBRch0PbsikCtGoJZsjMXusLuAMvE1vgHPB6aUc8LkKUOhVGk8mA
	YQ3HkvgnMq+gJ
X-Received: by 2002:a05:6000:22c4:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4f00deeee64mr3233101f8f.37.1797938935650;
        Tue, 22 Dec 2026 03:28:55 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:55 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:54 +0000
Subject: [PATCH 4/6] pinctrl: renesas: rzg2l: Add XSPI output enable
 control for RZ/G3L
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
Message-Id: <20261222-xspi_rzg3l-v1-4-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=11469;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=I+KdQCyGf6gwG1s8Wxaf0ZQ2bfMwcIza99iyzvfGRAI=;
 b=jhBaDEUK3IfFQ/FszJXoiTMMW7UbuC2xBlSTrAeZdNIEGlvHUAbUC9G35w1w+KSjV5gvbhb/5
 E/i9qzHHP6LDEdPHWHRQWaFbZPV7jgdh6WaX4EJLMysD/vBQBNo7xHG
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

On RZ/G3L the XSPI pins do not use the common OEN register bit mapping.
Their output Hi-Z state is controlled by the SORST_N bit (bit 0) of the
XSPI_OEN register (offset 0x3020). Setting the bit unlocks the output.

The signals are on pins in P7, P8, PG, PK, PL and PM, and XSPI_OEN
applies only while an xSPI function is selected on the pin. Check PMC
and PFC before accessing it, and ignore output enable writes for those
pins otherwise. SORST_N is shared by all of these pins.

Convert P7, P8 and PK to variable pin configurations so that
PIN_CFG_OEN can be set per pin, and save and restore XSPI_OEN across
suspend/resume.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 147 ++++++++++++++++++++++++++++++--
 1 file changed, 139 insertions(+), 8 deletions(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index aa78de7b1a09..e7f42e1b4626 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -184,6 +184,8 @@
 #define SD_CH(off, ch)		((off) + (ch) * 4)
 #define ETH_POC(off, ch)	((off) + (ch) * 4)
 
+#define XSPI_OEN_SORST_N	BIT(0)  /* 1: Unlock XSPI output Hi-Z control */
+
 #define PVDD_MASK		0x3
 
 #define PWPR_B0WI		BIT(7)	/* Bit Write Disable */
@@ -260,6 +262,7 @@ static const struct pin_config_item renesas_rzv2h_conf_items[] = {
  * @other_poc: OTHER_POC register offset
  * @i3c_set: I3C_SET register offset
  * @xspi_poc: XSPI_POC register offset
+ * @xspi_oen: XSPI_OEN register offset
  */
 struct rzg2l_register_offsets {
 	u16 pwpr;
@@ -271,6 +274,7 @@ struct rzg2l_register_offsets {
 	u16 other_poc;
 	u16 i3c_set;
 	u16 xspi_poc;
+	u16 xspi_oen;
 };
 
 /**
@@ -399,6 +403,7 @@ struct rzg2l_pinctrl_pin_settings {
  * @qspi: QSPI registers cache
  * @i3c_set: I3C_SET register cache
  * @xspi_poc: XSPI_POC register cache
+ * @xspi_oen: XSPI_OEN register cache
  */
 struct rzg2l_pinctrl_reg_cache {
 	u8	*p;
@@ -420,6 +425,7 @@ struct rzg2l_pinctrl_reg_cache {
 	u8	qspi;
 	u8	i3c_set;
 	u8	xspi_poc;
+	u8	xspi_oen;
 };
 
 struct rzg2l_pinctrl {
@@ -559,6 +565,26 @@ static u64 rzg2l_pinctrl_get_variable_pin_cfg(struct rzg2l_pinctrl *pctrl,
 }
 
 static const u64 r9a08g046_variable_pin_cfg[] = {
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 0, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 1, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 2, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 3, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 4, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO) |
+				    PIN_CFG_OEN),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 5, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO) |
+				    PIN_CFG_OEN),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 6, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P7, 7, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P8, 0, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO) |
+				    PIN_CFG_OEN),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P8, 1, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P8, 2, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO) |
+				    PIN_CFG_OEN),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P8, 3, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO) |
+				    PIN_CFG_OEN),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P8, 4, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_P8, 5, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO) |
+				    PIN_CFG_OEN),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PA, 0, RZG3L_MPXED_ETH_PIN_FUNCS(ETH0) | PIN_CFG_IEN),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PA, 1, RZG3L_MPXED_ETH_PIN_FUNCS(ETH0)),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PA, 2, RZG3L_MPXED_ETH_PIN_FUNCS(ETH0)),
@@ -604,7 +630,8 @@ static const u64 r9a08g046_variable_pin_cfg[] = {
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PG, 5, RZG2L_MPXED_COMMON_PIN_FUNCS(B) |
 				    PIN_CFG_IEN | PIN_CFG_IO_VMC_SD1),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PG, 6, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)),
-	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PG, 7, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PG, 7, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO) |
+				    PIN_CFG_OEN),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PH, 0, RZG2L_MPXED_COMMON_PIN_FUNCS(B) |
 				    PIN_CFG_IO_VMC_SD2),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PH, 1, RZG2L_MPXED_COMMON_PIN_FUNCS(B) |
@@ -622,6 +649,11 @@ static const u64 r9a08g046_variable_pin_cfg[] = {
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PJ, 2, RZG3L_MPXED_PIN_FUNCS(A)),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PJ, 3, RZG3L_MPXED_PIN_FUNCS(A)),
 	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PJ, 4, RZG3L_MPXED_PIN_FUNCS(A)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PK, 0, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PK, 1, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PK, 2, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)),
+	RZG2L_VARIABLE_PIN_CFG_PACK(RZG3L_PK, 3, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO) |
+				    PIN_CFG_OEN),
 };
 
 static const u64 r9a09g047_variable_pin_cfg[] = {
@@ -1406,10 +1438,84 @@ static int rzg2l_pin_to_oen_bit(struct rzg2l_pinctrl *pctrl, unsigned int _pin)
 	return -EINVAL;
 }
 
+#define RZG3L_XSPI_OEN_PIN_MASK		GENMASK(31, 24)
+#define RZG3L_XSPI_OEN_PORT_MASK	GENMASK(23, 19)
+#define RZG3L_XSPI_OEN_PFC_MASK		GENMASK(15, 0)
+#define RZG3L_XSPI_OEN_DATA(port, pins, pfc) \
+	(FIELD_PREP_CONST(RZG3L_XSPI_OEN_PIN_MASK, (pins)) | \
+	 FIELD_PREP_CONST(RZG3L_XSPI_OEN_PORT_MASK, (port)) | \
+	 FIELD_PREP_CONST(RZG3L_XSPI_OEN_PFC_MASK, (pfc)))
+
+/*
+ * XSPI Hi-Z (XSPI_OEN) control applies only when one of the functions in the
+ * PFC bitmask is selected on the pins in the pin bitmask.
+ */
+static const u32 rzg3l_xspi_oen_data[] = {
+	RZG3L_XSPI_OEN_DATA(RZG3L_P7, BIT(4), BIT(10)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_P7, BIT(5), BIT(8) | BIT(9)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_P8, BIT(0), BIT(9) | BIT(10)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_P8, BIT(2), BIT(9)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_P8, BIT(3) | BIT(5), BIT(7)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_PG, BIT(7), BIT(2) | BIT(9)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_PK, BIT(3), BIT(9) | BIT(10)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_PL, BIT(0) | BIT(1) | BIT(3) | BIT(4), BIT(0)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_PL, BIT(2), BIT(0) | BIT(8) | BIT(9)),
+	RZG3L_XSPI_OEN_DATA(RZG3L_PM, GENMASK(7, 0), BIT(0)),
+};
+
+#define RZG3L_XSPI_OEN_NOT_XSPI_PIN	0
+#define RZG3L_XSPI_OEN_FUNC_SELECTED	1
+#define RZG3L_XSPI_OEN_FUNC_UNSELECTED	2
+
+/*
+ * Check if the pin has OEN controlled by XSPI_OEN and, if so, whether one of
+ * its XSPI functions is currently selected.
+ */
+static int rzg3l_xspi_oen_status(struct rzg2l_pinctrl *pctrl, unsigned int _pin)
+{
+	u8 port = RZG2L_PIN_ID_TO_PORT(_pin);
+	u8 pin = RZG2L_PIN_ID_TO_PIN(_pin);
+	u64 *pin_data = pctrl->desc.pins[_pin].drv_data;
+	unsigned int i;
+
+	if (!pctrl->data->hwcfg->regs.xspi_oen)
+		return RZG3L_XSPI_OEN_NOT_XSPI_PIN;
+
+	for (i = 0; i < ARRAY_SIZE(rzg3l_xspi_oen_data); i++) {
+		u32 data = rzg3l_xspi_oen_data[i];
+		u32 off, pfc, func;
+
+		if (FIELD_GET(RZG3L_XSPI_OEN_PORT_MASK, data) != port ||
+		    !(FIELD_GET(RZG3L_XSPI_OEN_PIN_MASK, data) & BIT(pin)))
+			continue;
+
+		off = RZG2L_PIN_CFG_TO_PORT_OFFSET(*pin_data);
+		if (!(readb(pctrl->base + PMC(off)) & BIT(pin)))
+			return RZG3L_XSPI_OEN_FUNC_UNSELECTED;
+
+		pfc = readl(pctrl->base + PFC(off));
+		func = (pfc >> (pin * 4)) & PFC_MASK;
+		if (FIELD_GET(RZG3L_XSPI_OEN_PFC_MASK, data) & BIT(func))
+			return RZG3L_XSPI_OEN_FUNC_SELECTED;
+
+		return RZG3L_XSPI_OEN_FUNC_UNSELECTED;
+	}
+
+	return RZG3L_XSPI_OEN_NOT_XSPI_PIN;
+}
+
 static int rzg2l_read_oen(struct rzg2l_pinctrl *pctrl, unsigned int _pin)
 {
 	int bit;
 
+	switch (rzg3l_xspi_oen_status(pctrl, _pin)) {
+	case RZG3L_XSPI_OEN_FUNC_SELECTED:
+		return !!(readb(pctrl->base + pctrl->data->hwcfg->regs.xspi_oen) &
+			  XSPI_OEN_SORST_N);
+	case RZG3L_XSPI_OEN_FUNC_UNSELECTED:
+		return -EINVAL;
+	}
+
 	if (!pctrl->data->pin_to_oen_bit)
 		return -ENOTSUPP;
 
@@ -1449,9 +1555,29 @@ static int rzg2l_write_oen(struct rzg2l_pinctrl *pctrl, unsigned int _pin, u8 oe
 {
 	u16 oen_offset = pctrl->data->hwcfg->regs.oen;
 	unsigned long flags;
+	u16 xspi_oen;
 	int bit;
 	u8 val;
 
+	switch (rzg3l_xspi_oen_status(pctrl, _pin)) {
+	case RZG3L_XSPI_OEN_FUNC_UNSELECTED:
+		/* XSPI_OEN has no effect unless an xSPI function is selected; nothing to do. */
+		return 0;
+	case RZG3L_XSPI_OEN_FUNC_SELECTED:
+		xspi_oen = pctrl->data->hwcfg->regs.xspi_oen;
+
+		raw_spin_lock_irqsave(&pctrl->lock, flags);
+		val = readb(pctrl->base + xspi_oen);
+		if (oen)
+			val |= XSPI_OEN_SORST_N;
+		else
+			val &= ~XSPI_OEN_SORST_N;
+		writeb(val, pctrl->base + xspi_oen);
+		raw_spin_unlock_irqrestore(&pctrl->lock, flags);
+
+		return 0;
+	}
+
 	if (!pctrl->data->pin_to_oen_bit)
 		return -ENOTSUPP;
 
@@ -2445,8 +2571,8 @@ static const u64 r9a08g046_gpio_configs[] = {
 	0x0,
 	RZG2L_GPIO_PORT_PACK(7, 0x25, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)), /* P5 */
 	RZG2L_GPIO_PORT_PACK(7, 0x26, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)), /* P6 */
-	RZG2L_GPIO_PORT_PACK(8, 0x27, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)), /* P7 */
-	RZG2L_GPIO_PORT_PACK(6, 0x28, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)), /* P8 */
+	RZG2L_GPIO_PORT_PACK_VARIABLE(8, 0x27),				/* P7 */
+	RZG2L_GPIO_PORT_PACK_VARIABLE(6, 0x28),				/* P8 */
 	0x0,
 	RZG2L_GPIO_PORT_PACK_VARIABLE(8, 0x2a),				/* PA */
 	RZG2L_GPIO_PORT_PACK_VARIABLE(8, 0x2b),				/* PB */
@@ -2458,11 +2584,11 @@ static const u64 r9a08g046_gpio_configs[] = {
 	RZG2L_GPIO_PORT_PACK_VARIABLE(6, 0x31),				/* PH */
 	0x0,
 	RZG2L_GPIO_PORT_PACK_VARIABLE(5, 0x33),				/* PJ */
-	RZG2L_GPIO_PORT_PACK(4, 0x34, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)), /* PK */
-	RZG2L_GPIO_PORT_PACK(5, 0x35, RZG2L_MPXED_COMMON_PIN_FUNCS(C) |
-				      PIN_CFG_IO_VMC_XSPI),		/* PL */
-	RZG2L_GPIO_PORT_PACK(8, 0x36, RZG2L_MPXED_COMMON_PIN_FUNCS(C) |
-				      PIN_CFG_IO_VMC_XSPI),		/* PM */
+	RZG2L_GPIO_PORT_PACK_VARIABLE(4, 0x34),				/* PK */
+	RZG2L_GPIO_PORT_PACK(5, 0x35, RZG2L_MPXED_COMMON_PIN_FUNCS(C) | PIN_CFG_IO_VMC_XSPI |
+				      PIN_CFG_OEN),			/* PL */
+	RZG2L_GPIO_PORT_PACK(8, 0x36, RZG2L_MPXED_COMMON_PIN_FUNCS(C) | PIN_CFG_IO_VMC_XSPI |
+				      PIN_CFG_OEN),			/* PM */
 	0x0,
 	0x0,
 	0x0,
@@ -3824,6 +3950,8 @@ static int rzg2l_pinctrl_suspend_noirq(struct device *dev)
 		cache->i3c_set = readb(pctrl->base + regs->i3c_set);
 	if (regs->xspi_poc)
 		cache->xspi_poc = readb(pctrl->base + regs->xspi_poc);
+	if (regs->xspi_oen)
+		cache->xspi_oen = readb(pctrl->base + regs->xspi_oen);
 
 	if (pctrl->syscon) {
 		int ret;
@@ -3870,6 +3998,8 @@ static int rzg2l_pinctrl_resume_noirq(struct device *dev)
 		writeb(cache->i3c_set, pctrl->base + regs->i3c_set);
 	if (regs->xspi_poc)
 		writeb(cache->xspi_poc, pctrl->base + regs->xspi_poc);
+	if (regs->xspi_oen)
+		writeb(cache->xspi_oen, pctrl->base + regs->xspi_oen);
 
 	raw_spin_lock_irqsave(&pctrl->lock, flags);
 	rzg2l_oen_write_with_pwpr(pctrl, cache->oen);
@@ -3951,6 +4081,7 @@ static const struct rzg2l_hwcfg rzg3l_hwcfg = {
 		.oen = 0x3018,
 		.other_poc = 0x3028,
 		.xspi_poc = 0x300c,
+		.xspi_oen = 0x3020,
 	},
 	.masks = {
 		.i3c_set_poc = BIT(2),

-- 
2.43.0

