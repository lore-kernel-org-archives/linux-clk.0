Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575816;
	b=UAUWn/pSOZyGGH5zTqPvKK7rbIcAJXakw+3Kp32hG4TofkpOXPUF88ZlQ9ABcxQoADZn
	 WcVDBV4tKhKOCW/p3oFzlgf71ibgvyw0ewgSj5KfqGmqfw9ZSo0FgpqPNRKMot1/Ch/yL
	 Q9ni/sWY5YKQuwNvKCcwbHP/qlyVnyiuo/+goox9TI+ews49u9BYVa8XxCMNcV3u0SFcL
	 AotqT4Q23ADiJqIo7TbexN3l+w8jrtRjnIG0O1TLQ+IkVvZ7qAH5mgd41P2vp9byIO/Zt
	 HB6IhmTJ2jdPHoT0AeK2fDRTndlYjxecEMdDlUyNyBViSMAJAtTYXxZgt18XjWWF5jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
	b=kgKVVgZwSbtbLLeTPMOiY2i4KILe/C9Y9CiHjPuqvXPVhHP6Be36tFYtABh560lig1Mb
	 YkFq6IN2pQnD1uusHI7nI6T9NIKE0hcVHs6bRR7MrU7wfZKn0jUX6MBYvj9aKZwZKnV6Y
	 /IuNiaouU5qdP6VVT+C677/1MeYfld/X7AoBwixiAkrq652fh2iFESs+HRFu2MuBx5Q1K
	 oFN13sX/qdDkw2Xj/O8lDqigSFLBSHoAsIJKE7SpMNfO0ULrV+IEHs3GeH8841PvklhMv
	 rYs4DuG262s3fMXM0Q+sZvIhbYaOLV6znQDMfajqb2kKxmBoNqtZXZALnZkGHNKJs0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB14606A6BB
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 20:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB14606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5624fb87361so3162281cf.1
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575815; x=1799180615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=VFYIEiHqtQq53znwgU3hL3EzUV5D5u/RnOOI2p7KEEWFJ2fMzbVXjDuvQ3qweBSPdw
         8uUlUvvXWuJvTxag9AAWWAjBDQuf/EoRhMae0YxL6/fkRfzBZr0egLo1g8JCRW4w+RGk
         s3Uo/byJX10IWRC4s+1if8960Mo6PYKl3YZPeNKjmUZm3Gij20PPQ8Z0aZsTEU/Ui7j8
         uSGXaRwWzNRALMuULm55cX20gX6XZqTtpnKIE5/Pkd2XdyOJO/iBLW9/18P3rI7HdguD
         WAPQdFKRZ/5DON00vOZcOz9wED1QjZKthNlw5rqFKB1XjBcj5VAzElqhxFL+ITXXtYPk
         xPhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575815; x=1799180615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=WIvmyPPNmcvDv5xI6BOYJ6tyonKV0v5g0q+msfT7nHdHUprZiZn0p8utpkxRzmgAmv
         VWxZvDTY/9LODg8PnhmE1z1n1VEjIEnc1QAUKvhqXxGAgHjLpIrobTbJPo9w4rvpAmnr
         UMc8/ikU3zhucePLbNwEd6n/PfH6oQPNO5rF3L4km4J2t1uqQS6jYb9pXo+NVWm+2EpM
         caPys7p5I4Rqg+ZFRgWl3SK8vajaI3h6v7p6YkIOzFvI5oFWKEr9pVaR29DuSy6mKQuz
         3ZgodV9aVzA2e6N4SWJQPOu6I4sgdiySOWwoDpkiydHyW6bROzJFCA7u/qy3qg1iBecm
         CCBw==
X-Forwarded-Encrypted: i=1; AL+hErEyyHvcuLh3oThFiUHBtZhJeq91l5li1Fvz8gaN8meFJAKgXhpkejS3wklVqHQWtRhGGzqgjNkCQVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMddEDnqSC+D84xrfpAiI6OD+xs/YPrJ2IKvOzuFMd77GFc5w7
	SaaxvwXvh4yu/uTSExjemMR9dGFYvAFog+KIqfdKLR+7nEfAbHIxECN/
X-Gm-Gg: AZFdTZdcjYUn6gdfAY+f2LcPWPsnBGhVFZzB6YtfpT9LXlSdesmA7lVNhWuQg1sIqze
	qjK6s8PLBM7wOpj6G4bLs34U7qCwxUmkr6jH3b0XgiBRQtoRTFTRQrSLLbygpzZMlKqkTTeX9DB
	rZNU2xoym3X4kVHr7t8v4S0XFxeqXtbvSXfavNigLpR7ng9RL5mNEQGmBMj3yd+qDgs77naj7Qg
	tiJerQqFonx5WqhSytw+XczOf/2O5+gfwuLFFF0kYMMGFl/0isYjpRi1z7zLKSjPfAEE9f5NqeR
	FGKUm4FAapatEipmk2/FmYdn67jWqX1TOyhWbBM3g74RyjaYLtgYChnN3ASIDb+8lMkUYURqNKu
	fpdV1/SJoxDYAs+uvDIq5jKlbAE9TnM9kiVgCeyeAqwJd0Cy9JqjyCCOuippQW5SK0MGWLehgpJ
	8YSNLm4Xe/wWHRb+ZJx68aCHxe6I1aKrLdEeqj5mqBKQ0A/FfsSzLVVhZJprsRlGN0SmuNAJyuw
	qqiKZBRSVHADc6dNV9xyiearr2Kwp+/zwF6BvHRGyI0ZH4+xWSMEgvIyc/E6mCszXNDVOwJlDJX
	WnNIZP1ZanW2jJIbl86Fb2NcnYGDy04JHZ4Cs+qNoz3KNcbsdN16H9lu+2WfvPiXinBRIdZTD39
	KBUoL1RQveQ+ZcQkU1bzWV4UGtFInmRyoi/sfnXvlugN5P/zs2FgQfRKu8iwF
X-Received: by 2002:a05:622b:289:10b0:560:7575:5385 with SMTP id d75a77b69052e-5608f504ae2mr321551941cf.71.1798575815120;
        Tue, 29 Dec 2026 12:23:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:34 -0800 (PST)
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
Subject: [PATCH 03/12] dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:46 -0500
Message-ID: <20261229201955.731569-4-trijalsaha2012@gmail.com>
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

Document the system registers of the APM and MISC blocks of Google Tensor
G3 (GS301) and Google Tensor G4 (GS401). MISC needs a bus clock.

The registers of these two blocks are the same on both SoCs, so gs401 uses
gs301 as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/soc/samsung/samsung,exynos-sysreg.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
index 845e0caba15a..deddc38e719a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
@@ -21,6 +21,8 @@ properties:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-apm-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos2200-cmgp-sysreg
               - samsung,exynos2200-peric0-sysreg
               - samsung,exynos2200-peric1-sysreg
@@ -50,6 +52,14 @@ properties:
               - tesla,fsd-fsys1-sysreg
               - tesla,fsd-peric-sysreg
           - const: syscon
+      - items:
+          - const: google,gs401-apm-sysreg
+          - const: google,gs301-apm-sysreg
+          - const: syscon
+      - items:
+          - const: google,gs401-misc-sysreg
+          - const: google,gs301-misc-sysreg
+          - const: syscon
       - items:
           - enum:
               - samsung,exynos5433-cam0-sysreg
@@ -104,6 +114,7 @@ allOf:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos850-cmgp-sysreg
               - samsung,exynos850-peri-sysreg
               - samsung,exynos850-sysreg
-- 
2.98.0

