Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886744;
	b=Y3SXaeX2jYMUeq40oUfshuPTIj8/rkyvWv/Bnq7Li2Q5NSclhsnngQ9+QkqYW5FYXVft
	 u0ZxEcW6qjfbP/ZnuP8pNwsFFJechyzCi2pNHsC/auiIBGpgzcMd1cAq1A52Wt8IN6qDW
	 CD2OK4TOkIQ3O9QySMwrCIZtZU8hUmhMcZs7R7l7NdrGfwTEsL1x/kc+giZjSvAdyNRBY
	 vpUpGo6SKAC5HtfQq/n7FvtQXJVwv9OMAWq6gO+FODSLp4Fu41BKgJelt4ilp8DTyh93c
	 8o80gCbSgzY58Lh9HhUv5Krd9/dghSdznXXYkO1VWCCecad08mcu5xE5JACimrVVzCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
	b=njx5xfneXDd1KTPL/WE9V1qLYHQbjjnamIVXEOM1WRzqs2YxVNsAxxlFg+PPYoyTiBgP
	 Q8AxiMTgQXvmSbOJ9VG0ooacP35xt0M9ORHadQz37epsijO+190twjJKKWjTgAG1EGTBF
	 OOp0sTS5qbdjvKXIHwZYRk+umaA0S7a7CMcxYz4rtEe8sASzinQYcNo0ATYm14pQhxV7I
	 70SV0KiObLZopg5k3a/1itj4EPwUQGHJoX3x77Qm0CXOsp/Ga+gHqNYjuOMBiggPZiS4W
	 KLhILfUZMDBY4KAGonZd9KXwrb9xkMZVRYZXwLNEdt7TZy4z7S3hlgjl3XomXFG7sIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhRC9xMV;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62204606A32F
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 07:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62204606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhRC9xMV
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so12713335e9.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 23:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886743; x=1797491543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
        b=KhRC9xMVOVP8+uH4k8Jlkxgir4xMPrMskwmA9cVv1GcDy/Nz4PweoEh1sQxVujs338
         2IAlgutao72xi5LnOmAM+XylqlZtoHMEsRfBGWMIiPGbK7tye733hgtxaOJwIRh6n/Er
         CFEb6yWowEz+Ip42nqXup6A3lT4WFdt5fS/CRpaPkY4IHsXf/f7ut03VjyfSNXvWMWpz
         ATVnxToMzy+hk0grPOnpYAR3JjVurbOKvAgqxv0a/Yj27Jd6xv8ozcDB0mzUQXdPD7uL
         D3EsTyDOrWZHWVGcYqdPwFq0CNg7quYq69PGCJ2Q4Dv1G3Nwu5N2MJa+ro+qHrMhX0Jt
         FGVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886743; x=1797491543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
        b=C4mhq4Fm+NxZRq9u84eiNBKOyEwgKiQw7aes8isBI3lNa7QoF0x33mVT9+xgncMZqm
         Us8AveWyICvv8BW/9gvQjFZOVqIesnUr2AGPvWWsXPLdPV0u7NGq28xdUqktAsL+B/2p
         o92sT9ZCLdkWnDnYf/OYzZmDzUYLRGDf69fo30huRRyp58NC47PIwz9GhZ/ZB3OV4TyZ
         YItWRl5PSh2opznBfF87Bh0EjpFZCoYAjqHgu1RSfP1Ro87jHv8U0WHLHERX9Vg7dGE5
         FBFHe7J+j+TkT2EgsnPu784I1C2vox4VujSKGUClTwPJadFfwaEepAD2LAgwg0J6+4Ah
         m9sw==
X-Gm-Message-State: APuU4Z8yrlW9SQ+LWHa86J8dAupAhXAAKI2loOPbCzZNCE2iJ+B6WS1f
	KNMqaEPx1GtZy+b1rTrgKBFpVnoD3Q0nIsPcLGAv8OGKfYdpQ8wjOyhj
X-Gm-Gg: AZFdTZdSVkwfgS+M6ZteFGbn7kZzRasrleB/G89qy23V4cZzmjTq+17m9XwuxMiK0ar
	rSF2vGoCEwYofsEGHpIatAuBDDqD+PSiShfpOl4EwumIHFSCyxENgj1Xoz0kvm5JY1Ttxo+XR7j
	NpBd7/Jm/tQ4MPMccbbO2eKl0R3bpIzrZ8fAeZNTflNA1463uMX5BF2aw0mKAYQoBh8lvJySdmV
	xquKWY0FE2YuucoPVMbaBSVe9Xga/qkR3/u5RlEaZrUlaIgLM7qDYw2ou//D7jn4T5TODamVJEq
	lDuSb2/CL3R5hD7wUCz4HGaoJEg0lXr4jCyr5YCEtVyDPSrauURn5kVde4td1T63o0KSd1JWHn6
	r5si0eh3CMsCbpBC/17IHXCXJdL9zpoqpxPZ1GbK7rliN7Dqd9eX/y67T3S0ononQOFE3RKMvua
	2f5KK7w083hyg0SsVrcsHERsCIDjpXQwcJyZAmfa5HMon5okadyQLsdeDgNF/fn4C2f6aOveneE
	aQuXmet6aMSmrUQu0xqJreiPzM0o1ux3cwxPSK9xeD9eMPYyqWPLGdAuQJwpnRP76kNVPVpqbpO
	HP+T48jqRE0KZkRRnIRek35/xLDDDSPwde7jEseXfzxO49wm9D4eaBrYpjgGN5IrMQ==
X-Received: by 2002:a05:600c:8b28:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bc0ed484afmr85712225e9.17.1796886742682;
        Wed, 09 Dec 2026 23:12:22 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:22 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:20 +0000
Subject: [PATCH 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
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
Message-Id: <20261210-eth_t2n-v1-1-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=947;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=0BKta2gx8Aj+DdNape7kZ9L8a9hpQnIeeX1NuWDvTbs=;
 b=ZyH9oxqySZolQ5kyjZdxu3GzMUxkQ6D410aK8tgi7tAbMFqKnPKRKmJ8Y0F0jKA6T41qAAeXw
 NqPF9y+yvkbC/PkhFCpqJ/i3fWiAlNN0eVAqF/ssjQJbGCd9PQnQTSX
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock definitions for Ethernet (ETCLK A-E) to R9A07G076 SoC. These
definitions are required for describing Ethernet devices in DT.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
index d554106dec23..ce8dccb247fa 100644
--- a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -20,5 +20,10 @@
 #define R9A07G076_CLK_PCLKAL		8
 #define R9A07G076_CLK_PCLKH		9
 #define R9A07G076_CLK_PCLKM		10
+#define R9A07G076_ETCLKA		11
+#define R9A07G076_ETCLKB		12
+#define R9A07G076_ETCLKC		13
+#define R9A07G076_ETCLKD		14
+#define R9A07G076_ETCLKE		15
 
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */

-- 
2.43.0

