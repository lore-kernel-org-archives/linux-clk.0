Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575819;
	b=IZP8AeIqm7Uv98pDXomy3e3QqWowh3YNYsOyqUYvUdHK7D0tff5Cmb2rkug1DsPfzE4B
	 C7aX0trNReU2vgQgL+NBhYJPu0aLrQNobouy8u+mTmncH7kYCG/IWvTVMsw5YK2qZ0ah+
	 OkGKNDOd8RAzm8AXzi6FW+0vmLmxAwhFK7F3bPAK8EI5vzi2zJbXPKElItwUYZdjJUJWI
	 PwUnmPNcLp4uRd02TpvNG2pBQuOrZQI8d2PjRlAcwuInK/BK8iVcvJmhCc/PPJbvXPlsy
	 i/tNd2go9LtTl9mik0ofnBQh+x9MiA2qplSxJIyjX4eN2Md6nG5MemCvq6zGCAZdVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
	b=c71Z6ZSK4HpInCp3DYxFSeNzLGI7pu7vFvCoZ/lMmieXE0OSPajBY4JejQHv+VeBfmnQ
	 gxfj1ooW9nkiy2HBK/pU1Hr9zHCSN886Gg67PPnIRSgZFaSFpdc1neZ+G+iZYcqHh8M6K
	 Ja8wNhEfBigUVbnNTvPohfkmQ8ON9OGQy1+hJWKNjHKtHRXGemezvQT0WqS9ErIBFeJlI
	 saY002k5vxy1jRvvPBupiHVUeJstUV4fENhIcXP8D6L0lrmen2fiC+asU6g8oDjGKPX8i
	 2MYZfcmB+yXPu6FFjqUBiVRs1bB2H5TKWCvmhAYk3Q2sIimlo59ub7uKEbK9huyZkrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE6E60A2605
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 20:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE6E60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5608ce4f308so68848201cf.3
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575817; x=1799180617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=tYFIYQJlGRsAmhFaTBUzeX00FbrDdmtbvMXqVeVi1psj9dm0GUplHNSp03+o6N2qAH
         fbOWhHQ1TJ18+S2F00Y7Juau7w7PHxrnjFot8yTjdvvs00/VVcLcCWnboN1AwEgv6AnH
         2jXuLKVK6tuhIxpdKd5masfn4zyidCH9ajm1M5rOK55fUUiXAb02rKSAXFhp5ACclYv9
         eemKtUKSfx8eDN8XHGe0fvIkPS56888FWHtBEdDuyluLXleg9OcK6mc4o2VfydBuXkdZ
         lAYCB4u5KmNGL6zISXPfbX3x7OjjWCat3xe/nVq6KAK8eiciNhqz399W8KhgGuQuAuik
         t/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575817; x=1799180617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=pb5ChISWyOLjA7iY2eDFLBjgRf5Vgim+wJiAkDggjuTwK2v3fqTf6vaqMW25vvBllO
         MQZ7MAlU5wSh6DE7Nt4qcaJHeh7YI26faJW4EsbIe0OqzfJf0/S1gugsOW5jLUN7xCDx
         paA9kyFHTTbjJIA5a8BHvMRmJL/IKHq81eUJI24RXW26tTjhFNFb4pHsxNngqdJUEhEL
         n92el5zexyLKcrRSQIhYaGMfPrzfaa3HK8h3Y4KZ4T9a/9Hx421WM6cn+yk0eqADX0ir
         2jdYBPP+BO0kl8fNGEZe/KDOHaADHRXRTi96pZn+WAaXPEyu3ZCNGS7HSavj56aJzlcD
         SJNQ==
X-Forwarded-Encrypted: i=1; AL+hErHwUD7UbyFaltfa6ScluW6yT22F7f0R2k1w+mC4j3MCQBaxF4KzBZwuTaKNST/fy51PSFSgtAIT4HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT+rw40ZWuBfTLBTYNJgBluwVBz1sxCaEqW16E5YVc2er4OSpi
	satFSFEJmc7tzV+B3sX3PPklHX3yTe/rBwdunzI5NF/GMuxBiRdxm93d
X-Gm-Gg: AZFdTZd45PjJROiBa1fYI07swbvydzkCYXjsyvsDVIRaxP2Fc+6vz8udRtzhwb8hoya
	6Hj9M4gP1ARE/t0NHwx/grgYRlSw/9AqF2OciHYQmrxwGv8w4meGff90R9g66luULCEqdt9Jwnn
	xdO1Wt2Dg6xh02DwKW/j2FpmNhq1izt022t7aN39BljxPgdqabkQLHW7jvPPP5CO5i29kKBL9/e
	CyPQIaeK5Wu+jIL4zK8iMVzjmac3VNwyiNtt4+N3PGgt59yjIUpL55oaNwjIVjm5G3a0lf6XX00
	LR5ZHS1/ZgAB6zz/Rwe4HhOuFPaq8SrHm2jRFP9tjm3tCJ4FTt4rKhz/XK/LfgTTgLP98G0Xz9L
	9bky1OLc/PbFph34Swh+7/ZTp6iVuv6d4uKD141TuGgQD2j8VxHDH0PVAe1RQmjSJNcKeH5EOmg
	xeAigC8ubAmDlhPy6Z8qOirUxh24T9Vvri9QH1mhXtZHvo9knNKdkyMp9Y3KfliTe0u90cgAx8k
	VLfLu8pI7RvW4aDG8ciBnw/uDA2TabPgnAYfGtHthDJUdofe3OcY1StidBsrjpDHFEdultBCi6p
	C7U0IJ9S8c+1L6QhEJfykjuHmTJ2X0GgJJKrrZvEJ+RSbmws+iWryhPDGbLucU9uVHSk1poBwWg
	s7D9r8aySIgmPDYQE1U0yXuAUFAgOKzKBNBe4P/KzDFKq3HoetS6XegNz8VaYVQIgC9QKTHCb3g
	Eu/zV20Q==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr402401551cf.71.1798575817494;
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/12] dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:47 -0500
Message-ID: <20261229201955.731569-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) have two watchdogs,
with the indices 0 and 1, and the same PMU register layout. Unlike on
gs101, CLUSTER1_NONCPU_OUT is at 0x1520 and CLUSTER1_NONCPU_INT_EN is at
0x1544, and bit 4 of the OUT register of each cluster enables the counter.

Describe what the cluster index and the PMU phandle are for, instead of
listing the SoCs that use them.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/watchdog/samsung-wdt.yaml    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index a32c47831577..cb37d489e72a 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - google,gs101-wdt                      # for Google gs101
+          - google,gs301-wdt
           - samsung,s3c6410-wdt                   # for S3C6410, S5PV210 and Exynos4
           - samsung,exynos5250-wdt                # for Exynos5250
           - samsung,exynos5420-wdt                # for Exynos5420
@@ -28,6 +29,9 @@ properties:
           - samsung,exynos990-wdt                 # for Exynos990
           - samsung,exynosautov9-wdt              # for Exynosautov9
           - samsung,exynosautov920-wdt            # for Exynosautov920
+      - items:
+          - const: google,gs401-wdt
+          - const: google,gs301-wdt
       - items:
           - enum:
               - tesla,fsd-wdt
@@ -51,14 +55,13 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos990 or Google gs101).
+      Index of the watchdog, which selects its registers in the PMU.
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-      Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos990 and gs101).
+      Phandle to the PMU system controller node, which controls the reset of
+      the watchdog and, on some SoCs, its counter.
 
 required:
   - compatible
@@ -75,6 +78,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - google,gs301-wdt
               - samsung,exynos850-wdt
               - samsung,exynosautov9-wdt
               - samsung,exynosautov920-wdt
-- 
2.98.0

