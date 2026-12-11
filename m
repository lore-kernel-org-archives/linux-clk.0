Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997525;
	b=uiZS+wX2yyEJVSLfyqsgp8WqvfOeCfgFpw/44QWerVaIfWArxx5fomFn+EgC9l3cTlZz
	 3tZN1S/kOnqmoBav7sb+g01w+iYsLX/PdeB/EpVPNoqshAXn6PqRuyXF9BDHVI5Qa5dZZ
	 wcSigWKHb1gSZXU0kpUO39H5q7XVHs89ytPtaW0B+N/ZttWOIQtw0o2iipUOlexfvL5Rc
	 AdOCN8y21HObtrGP16OeLwBngsF1KpIwvZlJG2UokRcOfSpZPuko+4qr/FDTtdXEX0xU4
	 nNJ+b/d0QWDKP7SEG+swsYF3Zkr8B7M/6uJcEU9jZNZdRyjG9XDhmU7nfJ7ibGJU5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
	b=Hdcco+kq6XVDAMVBuzzLDHbYh8D7eHY4FPHooTdahqZ7MeGXiFOVYFuVh9evi7KcVfVs
	 FI/9LWUWQBR72/Un3/uDnFVh5UrAKYV2dXiW98s+qLhWceUWQJd6MYkAlNw/nzivH/Vu9
	 w5xzFSBb8SNoZOcfjrMbC9ioc4GImEEWy7ViX5a8MLH9jAoibreJC2aCPQPej/6OedqQe
	 X7iYfIv++X1fn6UJ6saVKIwyXEHXGd+Pl8GnehvaYFlxvl91eQ0o7amdW4dLzILI0pWTM
	 yC0rt5VwMDk8bNQkQt0Y02IwFT2no9cbr9qcoLkDv8H1mX5snNr8ExApIxGz9t56oWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SuAuoR5/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BB5606A331
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BB5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuAuoR5/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7269635e9.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997523; x=1797602323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=SuAuoR5/XuB3NtNi74Iq8q6q2YB2tVLlg28+2A7IxChDYAjaMADZwu06OlspjtM3eC
         QCM90JrMVcjNmt4DXgoABb82bNV35SIIxtuQ0kgSUgjOV2lrr8n3urluWnLaQeiuYj5O
         Td5/QgNxrtfoEJ3gq7EFT26Kr/7B6kwdtN/ICKK3j0umrCHbLBDoN5pS1oBM4/zbnf4r
         CJW7ZwCNDBRRqbnKTFJ5WQ+pMtlzAk/KIjf4CNTkOUtzuzVQGNuski4Qu3oQ6qHia3Au
         bZ4gaI5V+LRKlexjH5VzOgS/bukpStepZj6AXnI/h8MC9VH1RRbHG8vEzpjwgSSxJYoZ
         x5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997523; x=1797602323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=aNsl1TEUMBHbxqqm8lwEfb8WCwFZFMzv2ulV8E7Bp0zQZkqQI4oNTps7jWIuF0ovJg
         8q8pFxq/uCiWCgLnAS6FPd0ydyNUc44ZYPblge1ys+jjgpZ06TyaLhCbpVVbLN5blub6
         4XwpnYVeXbbpHH816XcMV2v/9oVKn3DfP5mnZc3crDCnY8u5lbalSfvh6S4e+mAUZ/EH
         Wi3yIEolSMC3FnOCeDdPL0VjNMCQrboMYTTMTqNRZZ2SZUFtGQXSNIePWW+RYnyX848X
         5pJmYUB1O4i6AGoAVCMzv+Q94kkm7FytTjgNIuHRlnL7V48ccr3RI6CsgoJ0V57WJn6F
         rUyw==
X-Forwarded-Encrypted: i=1; AL+hErE0tJj8yUXexZGJdcaAKNyUsINg6FwoMlxp/vJwkcMGbx+5VbFUBWdZj/+OkzEucFQ8LLvyttklCHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dpJDgafsZX2elVfdTvF0ygozkU4hCXrMWR+/kHm9xGreKsljf
	RXOv5dzypEzHGFvkDoZrfopm1+M7EP3gmaGW0dT1I29DIJ9uSvE6loRP
X-Gm-Gg: AZFdTZceJuRjhMTSNrG1DsA3TLgXWtXOxLejfWZ82TyAPd+9/7WSYxaPZEoGps/Piem
	nliZVdDBERlKjG9e/gpC3OJmmBRAyOGZDaRYaKqoP+eaZqp4UjMFIldI7OpgkyaSFAS5LxsaFAf
	sHwTLulA4ba/oznVVXTETZsoLbSDdWQOFem+A5zdj0ttPB47H98WaJ8DqB+hroBVbx0+MB1rotJ
	eWZ3AAmuFFYi5C+Dq61Ou8ZZ05q4CAkDcuhDhT8sH/CbvS83SDkpnVvytqDt1wVbnzxLbEhNfrl
	vjy3cEqkdeZL5BlE5xxQVISM8a+W6+NwW8r1SsaGTk/3+/gxfHCZ3yZC68fm87H3AgilpLP4152
	JGGN5Ps+kiGQim9UP/4TNf66xdUER/HOjHSE2DXKs738+iWKaBkqFCDRIwPXSIBGXXS9FaSvvLo
	6OX/y6PoSh1axJWB2ukH7tnKmqPW4SdeRttv9UIGQuIwG8UpvNqQKlHYF8wWdZL7qQ9mwnlmbfz
	jNC9vDRfeejrESBMlt/biwtCuJbMdbqiGG6hfrL1uNpHZfGewZlXgkFco1oNJnvxKS8CcGqqjha
	ZO//xLOAw3IxI0aZ99GC9N8KtWT6YopWHAnW13LAxQHnxQZ4U64=
X-Received: by 2002:a05:600c:6d05:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc27b5187bmr34999675e9.33.1796997522620;
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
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
Subject: [PATCH v3 1/9] dt-bindings: clock: mstar,msc313-cpupll: Fix #clock-cells
Date: Fri, 11 Dec 2026 14:58:29 +0100
Message-ID: <20261211135837.1216279-2-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The CPU PLL has a single output, so #clock-cells should be 0.

The driver registers the output with of_clk_hw_simple_get(), which
ignores the clock specifier. The cpupll node in mstar-v7.dtsi has used
the value 0 since commit 6979b5fedb92 ("ARM: mstar: Add cpupll to base
dtsi"), and its consumers reference it as <&cpupll>. Only the binding
says 1, so dtbs_check warns on every MStar Armv7 board.

Changing the value breaks the binding but not any user of it:
- every in-tree DT already uses 0;
- a DT that followed the binding and used 1 still works, because the
  driver ignores the cell.

Fixes: c952e5075de1 ("dt-bindings: clk: mstar msc313 cpupll binding description")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    v3:
    - Explain why #clock-cells is 0 and what the change breaks
      [Krzysztof Kozlowski]
    - Keep the include that the example needs (dt_binding_check failure)
      [Rob Herring]
    - Add a Fixes: tag, use the "dt-bindings: clock:" subject prefix

 .../devicetree/bindings/clock/mstar,msc313-cpupll.yaml        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
index a9ad7ab5230c0..21f3f9a5ff923 100644
--- a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
+++ b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
@@ -18,7 +18,7 @@ properties:
     const: mstar,msc313-cpupll
 
   "#clock-cells":
-    const: 1
+    const: 0
 
   clocks:
     maxItems: 1
@@ -40,6 +40,6 @@ examples:
     cpupll: cpupll@206400 {
         compatible = "mstar,msc313-cpupll";
         reg = <0x206400 0x200>;
-        #clock-cells = <1>;
+        #clock-cells = <0>;
         clocks = <&mpll MSTAR_MSC313_MPLL_DIV2>;
     };
-- 
2.53.0

