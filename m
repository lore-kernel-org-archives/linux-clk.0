Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575821;
	b=zJpZ6jLmHjEpbVlTLPJ7fSZgpOYO+HdDVeTyNZlNFndO9mDIBXiffaVIOran8IhxCBSl
	 FW3JyeqxlbuiE0DuynV1ULkOHe7GWHx9atTi+SOsF8qluj4FyXOyUzBslGR+S0MMl6Sng
	 UPGuR/ccqOmXAqte6+cJL3wwuTxCdqdnsMIRDDsPK5bPT0tOPsgTD0ZRfvHv8g1tPPFXU
	 efb8y1DQ8eFb9yURcVWkE3ZKOfCWt42mynnR5yXyBvp+raJ7lYxANOULmmAZUy09uid1A
	 tOCpc0I7DYcIiasQos9dhzjX1pUSXdQjgNaRYXf4wvS8BAHrrL92IJqWiex2I2wo50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
	b=bUET4VkHpJBZk67bJhgBU5kplo7KD2zFdhyWvHflnqdelvC/3/ycJxA3ARlEu0xnpAWs
	 x69LhIxInMmejV6bXUEO38V02kM5f2EKtrkq6XbbZ1uqunItaOQS9ERwCKpgi/UBAEfB2
	 qDL9GGUptfTlyRhY6Sb5Vot9vKs5/RRnU2l1AQEuIh94ihTDjUFtqdrHLFa9uUU3lpAla
	 aVjzSxmjZoBqEjsB+JhYwxpOIfFNYtwH3igbxpIsxjKpHmBzajTIxsdpwYRygH8lBP3a4
	 S257GBCkjv+rFlKRnOZyB11iYBbdORWyhzLPgOGn19URwnIwE9PIQd0UcMkqZMQPUSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46D360A2619
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 20:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46D360A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5608ce4f308so68848491cf.3
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575820; x=1799180620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=EVc7WLWKjW5YECWRRmZJ5BRy+bX37cENKZO6PHJmj4Y2a7nDwaAKe5sZtSwBNayH73
         cP6cJE811W0xo771TrjV28yr89MtdBvJoSWYi3+MMqTosL1EKy6RPfH7dwnbF5qeafMW
         n8BTD6KqrDrklbVcv15eawMdk6w1MZvY+q7bhLZWbHQsWAStjRyVoYgGZgQa0WJJNMzg
         2HwyK/Jr8s9BNBq1z6PLinLYjFZWX3LsrzNf994zUNVjvkzKzyni+tOLXkioGe0CRSTm
         UG7q7xo5R05of5QdH0k8OvAn2Y9CQ8Bk/4okvsOGxfiJE1m8+l5ZKmN4eBB4v5fv+Fk5
         Br6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575820; x=1799180620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=OKXCf/4bFprC7e1DSbf2RtSqTahGM6JUff2OPDzvnx528/kKkuSibMVYRm35vRsju+
         O3pVKZcngrPSDvQuJ0Xv0ncjZWwOm3AZmTNbClSlY/qy35Dg7zvqIk8UKV6fHeLFfPoG
         s2CJ8QCNjUjoCp1R3TBS7hDnq1qFUSkprLRxOGHaydcmH6GqqDorNzuVLaCz8SCLJRtQ
         ZC0xFgavr9hKJEaaB+ovTrCd5k6v10Td6BRqsowB9RD4w6rNuo4Sd/PTzyXozDa2M2HK
         Bix9/nVHUvkslQc/CWjFbr8di2IQVC4yuvrDIOIVgcFXARRI6M5K/SgKuj4BHTR1AlUF
         nF1Q==
X-Forwarded-Encrypted: i=1; AL+hErHUTSaHZkV/hDj1FAxCeL7DCy4N6yPQEEemk7a8uBb7C6Htki2hZe+3IqN2IqkNQ6t4PxxHrg5sVNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbgEoWdjtjNH/H97o19EEUFGm6rP8grpnS41MkreLnRZft2Xtc
	3IZN7zGSaR76d+xm12oTFGLDALEMTEZ7yXIkYQpWkla8I8t43dTmYHZd
X-Gm-Gg: AZFdTZdq+Ys1WsuiNhflPPiDllRld0lz03Ua1Z3HXbrHPoeMIYkF/MfK2Codi1qqRQf
	Azz3Kho/qJxH+nAiRFbrCpj6QkwRGGKES4LQkMdP89G+TszYOfJRYn8vb0HCj/df8N4fqIcAetJ
	7P/RdEx+hxSCrlRudXIQ3yKcYf63vL2dVAmUf1Hnp2Lm5ipgfZ5ypGSv9QAft33hvxCsVhI6yDj
	V46N6h9gQ5rrtr2h9COQgi/4Z2KFvRkKNR7YveIYxBYFwZcNfyM00lZyAIEei3r2H94y5+LH+1+
	ehC6Zc1LYqJ8Kmqw2yHFUy0P8OKIwHStGl1DHt1N4B84T7PH+7wKuknFnT1vR7EmdU5fUFg8810
	7DtBRxW9+FlS8VLGazT/frt9DTnKmSQR06Ph3S4vALhCcyCFcUfyyHr7ylSP4DTyZMytcHH2/mJ
	BNuW3lsm1w4nOoVRLvz337yoIysUpF8EoGjfEoOkEB3JgnVRtCawNf7bdF6irkHe8HaCQUpZFDv
	pzR8wwEFiAST2zXFmRJjipxZHBgYbl0zC7RKQ85DGpLok9+dMh9tm3J6n/7jJGQtVsiX3F3VYn1
	CpYHMHi38j5aqlR9sUHSDR2Jic0YAkKqpHosh3Uc3A4U9R9KiF0K5SZQ8WpP0bYA4ejqFeMVJj+
	Jvs8ZmKty3RE/wr/qeSPQdUw1AMaK0Q91iZWwPiNT2ua2n3CcX5UD5XwgE/t6qk8y+ph45WfGKf
	CmErlaZA==
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr434538301cf.4.1798575819875;
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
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
Subject: [PATCH 05/12] dt-bindings: arm: google: Add the Pixel 9 family
Date: Tue, 29 Dec 2026 15:19:48 -0500
Message-ID: <20261229201955.731569-6-trijalsaha2012@gmail.com>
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

Document the five Pixel 9 boards that use Google Tensor G4 (GS401). The
bootloader requires an empty ect node, as it does for the gs101 boards.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/arm/google.yaml       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/google.yaml b/Documentation/devicetree/bindings/arm/google.yaml
index b5977e20f393..080790830e5f 100644
--- a/Documentation/devicetree/bindings/arm/google.yaml
+++ b/Documentation/devicetree/bindings/arm/google.yaml
@@ -13,9 +13,8 @@ description: |
   ARM platforms using SoCs designed by Google branded "Tensor" used in Pixel
   devices.
 
-  Currently upstream this is devices using gs101 SoC which is found in Pixel
-  6, Pixel 6 Pro and Pixel 6a and Laguna SoC canonically referred to as lga
-  found in Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL.
+  The supported SoC families are gs101 (Tensor G1), gs401 (Tensor G4) and
+  lga, also known as Laguna (Tensor G5).
 
 properties:
   $nodename:
@@ -30,6 +29,19 @@ properties:
               - google,gs101-raven
           - const: google,gs101
 
+      # Google Tensor G4 AKA gs401 SoC and boards
+      - description:
+          Google Pixel 9, 9 Pro, 9 Pro XL, 9 Pro Fold, 9a (Tokay, Caiman,
+          Komodo, Comet, Tegu).
+        items:
+          - enum:
+              - google,gs401-caiman
+              - google,gs401-comet
+              - google,gs401-komodo
+              - google,gs401-tegu
+              - google,gs401-tokay
+          - const: google,gs401
+
       # Google Tensor G5 AKA lga (laguna) SoC and boards
       - description:
           Google Pixel 10, 10 Pro, 10 Pro XL (Frankel, Blazer,
@@ -53,7 +65,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: google,gs101
+            enum:
+              - google,gs101
+              - google,gs401
     then:
       required:
         - ect
-- 
2.98.0

