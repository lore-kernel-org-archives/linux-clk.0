Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575812;
	b=SuX99ojcbpuBJPW6YxoVAyHrX+Q9LDNk0P5A0t0PlS9lCJYlKAds5oU7EHn1LtyfQ646
	 avwCYqIZNg2i+T3s3tiTqyWmOk31euk6Jb9gqid6jwtLtLeR+56E+X2m5T/v0m0Xn0qzm
	 GT+7k68BFtRJXsZFflW6YtZ56NYlENOBKCoYCMRUAyU9susmbw7XU0rrAwXbfplQ310Vx
	 KUy1ENNvf300xXu1//fRg+FhvYr+9VN7HO8cKKmf3dZJ9JENuGjViM5tRzjUNJN4jB6NH
	 v4RjAsCokAcc8DyhIbX1J547FwIoWRQEyubzWpY1nYEASaoa5h+IKDQM5dav/61gQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
	b=NeXYWEdvAfriFGtN5nYFkmMI4H7FZqiulmnYL2TVuR9m70ApD7m49fsNZe5LPfKbWR/8
	 u+wA+JWiZNp9Cd2ZbQ8tc/lI41ctxnjD4gMnGDRNEb7Uh+xGZCLcsN9S1fGhykzn5t6Jo
	 RZXqO2aoWwg4262x4JbF65Hiuy2mODH8Ftgcuxxm3qhgkRraCTOwortjYYJxDU+br6oAs
	 dnK/nzyltA0xqzlPGG8Lh3D6gwoMy9j4p5RCuAZK4qCOU8kjjOeoC5IkYLb8aDc/7wv2n
	 pMFKQCiAZpCxNr5bhl/pS2WvMWXn/JcAooFjKuBTqLrQLAxk1OX4odG07mQrF2/wrGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BAE606A691
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 20:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BAE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56075a8ef5cso67332051cf.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575811; x=1799180611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=m1iUlu74DqXY+ReA0cXYXqbh4urJUeIhdCA7rkiYjFvBKkQuS9oleXMcBFFl710wrS
         yIEzHP9/Jqb4Up5MxObSX0Cxa1JosNgiSb9otTXDoxu4NtaiRzDh5FathLXCCsqv67B/
         Th8PROhCLqRSasbcI0KVxJW37U1ctsg5+My/DZjfOU+YzO4CHu12xjGuc7v/1UMZm/zN
         0hrAjdiutoxiBinzQo+Skkuhzl+jQ+w2Df6ffawQ3MOIHWmqbwQR/bLtsPb5Dx2aTHpD
         SOLgkzLs8XAGVh5oiWSMLIZkvHw1Byqiaw+KWH/SaGN1qcQ91IHn349vJW0Cl7Ne8D3W
         Stfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575811; x=1799180611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=YBBLqjeS67MuGncZDUClxcAUW5ylh2vdahvZyumI3ynmbl2swL6akIDysE/h7UaS0y
         hODd1VC8cGCvX/YIQeMSxsMph0i+n7Hp7xCLs5+8cknrBlVjtHleqbJDGY8Z0wj7IxjY
         14nSbw4utdzsqZoXNItHIWJWxE5FM4X7t9v0K5Jq0SN8Rx6bvfA8oan0JdSNxSiytjYN
         y1KAJq0DRkGe9iq9CxUr/DoI/caiYHiiYP8yFd4weRTtkcIATlervHcNUGqzbUCZMIKi
         7sy59oQKjiPyu5QQRgsqvi52WuSLMJbDBWWDbs8c72ehx2w5/92+uUaCFFB8vxPFXn9i
         j8wQ==
X-Forwarded-Encrypted: i=1; AL+hErFMeJV06tEAcP8Pv85xIEZZTYV6rFrdp+wV8+3racjx+2OpiwVkPyIB/s40ECju10BLzvJPbtnEbU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMl9hMbMLywCvZxBvwejX2tm3+Ux2K8NfWhMuWrtBMIjIbRSff
	yTbsAm1FvJ0yb9+GTU+RLgVBKqSoLbYzmTWOvpbtZLURxCFXmGj0WGP+
X-Gm-Gg: AZFdTZenN+BOfLLVZf/glWamtIeoCd6cN9zWcu370zZ972qZq9HBbiXQIy425nSovPm
	np4iXuJKsLjaelRqF8FLStR/P5L4azhHLW685hdCM+lUw0XyGpNTy7EB/2DHkNCm5IYN6q6HPs0
	8xCF6zcOLSpgiMZg4Z+gv7GNl+hGOF7V7nyWCm3AmOuubdvC26GM+zHBKBD54q4iO8ORVj8OuIN
	qKZz1C6pbJ/4nKmegfh9kONYI6anSk9sG7h85lAhVBeitb/1xzBagC7Og7Vd0fDbcXDLwZdrDqo
	enoDTOLJsn3e6SgjSA/Gz2dAA/qeMp/abHYGLb4Sb18/DVim4w9e8LbjgAlGE6cOx6sRdbU9nlX
	a2TFON2LMKOQhQ3lfR5v258r5o/3o6u8t0z5BPK0uAnwHCPmf7jLBitkrCrjKmL6P9RoFl1RWxH
	gWQUep66ORvBNQdQLWf7IA92goKJC2FDGlTgKMIwdCXJHGtJN08uBW9WtRwJZcxf/meQiwtGrBE
	2yYumg7at+STugWsjVQ6tUvUonSwaDyCAxlumiWq/x4A01a3D60ZGwDPnmrc0IKjNcioIvlO0/H
	/CZX58XmKoaBUMpLFRtCpoyqkYE1NgJbAf0I9icYq3/auWLYJjTtuJ1oFf0p7gUrYLOtSR6OZ3Q
	3GCsmn92t8SpiJuaiD91iW71A6DlUJjMHgd9rKF1WtyS+JT6jPtxAHrDtNniy
X-Received: by 2002:a05:622a:1654:b0:55d:3721:872c with SMTP id d75a77b69052e-5608f50605fmr445885341cf.72.1798575810726;
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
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
Subject: [PATCH 01/12] dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:44 -0500
Message-ID: <20261229201955.731569-2-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) share the PMU
interface and the register layout, so gs401 uses gs301 as the fallback.
Firmware handles the writes, as on gs101, but some register offsets differ
from gs101.

Allow the same reboot modes as on gs101. The new PMUs do not have the
google,pmu-intr-gen-syscon phandle, which is only required on gs101.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/soc/samsung/exynos-pmu.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..3e51812d123a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -14,6 +14,10 @@ properties:
     oneOf:
       - enum:
           - google,gs101-pmu
+          - google,gs301-pmu
+      - items:
+          - const: google,gs401-pmu
+          - const: google,gs301-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -196,6 +200,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pmu
+              - google,gs301-pmu
     then:
       properties:
         reboot-mode:
@@ -204,6 +209,12 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: google,gs101-pmu
+    then:
       required:
         - google,pmu-intr-gen-syscon
     else:
-- 
2.98.0

