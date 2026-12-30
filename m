Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669882;
	b=DsKTdC7ghZjzPhsz++I3+ezR0O5ChIjeBWM6GzOKmVIm7jIo50HI8mdank6SoJibOhJJ
	 2ig5zUL7Jtmv5GSlBDQ2b0OUKP2J+8pdEV+hSYhX7A9uCCD6EYE0zjb+sPEJLU3Ji68o0
	 KKD/b5dAOCFRaLb/NUQVeBg5bofhncSuSeuTLd+Qppsj+SCcrPVbbiS/dVw5Gzi+5EUsp
	 FZ9kq7zcvgVD0uAqY4EZtRf0V6LZLx16wVd7tc+MwKuPGgb8vctGCdMBialSUxkOc+ATo
	 MB56ceky15tx75hmqlbCQimCjFIRslHYVyBfQblIDXQGythH2UBzrZ3veOU1k+f6Gtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
	b=vnpLGMyOU1UFXYs/R6c+QViTcXEs+JkX/p9KTqhX5MNLssndWEgkSCYO68gSqHrWTznF
	 qtLmHjDwr1qQgdpwGMBS6REXUaUvSfnSxM0MexoRhT0n/CALM1PVJsvOTFnndH9AhLaEY
	 GV40dYDN2aGSXVZjz6H6SPi5xYCdc1bNp+MUIE/EDQ3oLD8dnf8scd/+W/Yd5Pot//CT+
	 JPjacVLJ1cp58Ld4AkNF4fo4OUKol5KFq5SqIqeUlcmu3VzRxZ9ZX5V14o6Uh+TutOsv1
	 fUKlRu4L6vW4zmU+4j2o6MFRwlA+626jAIFRnmH5+b4xn8fwMeuwFOxxbJHMwHdOang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Lk2Tb39C;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA76560A5BC4
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA76560A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Lk2Tb39C
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2767602f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669880; x=1799274680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=Lk2Tb39C5ouVuiWoTeeJtEXxlb8li0RgcgyaBQTisxj2ybMfNzzIMKc4DQO+JKkilo
         VSQyPU+tB5Vas7e6kiRQ6qIbzXiv3wnX8M7orTdOUvSSCmwiR527sEuagHfxquIuu/7w
         6i+emRy3aTjWYhq70hWi+ql1jneA6db9Bm3KA9OvL6+OrxBv3t1WYmjEyph6GZVGiGaT
         g2kJSw8r+cr887HIv3MMA2EdQdK3RvNIfGqiptMg4FNWu6BAkTV+gozOVNfq0M7F7ghR
         NS6QLlnja4yeNRvhnvpkOB0zY4xQus/a8gOk1waDcNbyMt+bl0oqWKt3qhFVOxjYtyu+
         m2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669880; x=1799274680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=gbCOfn+jThkEK0ZLuVKAEk1LIenou9sgyQcBEulD9g3iWoDxY4glSQhlxboVEOslNl
         GDI7sJHhBHx5j80OYC+VBAD1F/uePbniGG9Bh+h2DlwcLlRZ3BeWPhsO9HIxOdjB/SI2
         B5tVkU6LxbfAAt9gQXMa3rBDYdXQuvuXbwAPjz00jdKJPxr/ueAHNedkqaDd+4vozYgB
         vMIG0QI1HVvNN+CuV+ITMjTHrTJEs1h9HGLQdIB7KwFuMYqAkoFql1evqaf+wyRR9Ie1
         TMJ72fhSJE5R3K0ijaAV28dSfudcv+edgUb/S/7No/SIilapaV9s4LS/MO+SdvICtpY+
         tauA==
X-Forwarded-Encrypted: i=1; AL+hErGsWEXKhwMPJQUSILjE9zSFVcv9FrI6aId5HVUydRphpXmUoyofbGknV0f1Z+IP4YXc1zp96r4v0yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uECdMsF5K+8pTt9BqF0Hw2oJEUPTVvDtTw/koXc5dpdPwNmHBRo
	R6fVzow6LYFi+MTjFVjHsXuuS/uJd6vvQ4G4RCz9Yl0kOkKZIPNYeujFalP1RGTmB70=
X-Gm-Gg: AZFdTZefSPt/9UYSu0NOmSHazMIzXbd37d8C2IcTAropz0oK22c96smDwJOnwVjncgb
	pR94aHw1vvTPpzfRJC9rNaU9yNqwKmRq37TA/qPklbS/qrIDgzq3jDrd1mlM2Mg5/H+KuQb9q99
	vdZyi+SePpOrbGr/gBO9uMsfC7h0+NMjo6zrZ2DmldM9BfH+HTsd9WL6UIolqNreyD1GWAA24nb
	nJGbDly5jIV4XMqHSYdZWWR+fGndr86aEh/zRWsocHgObZgBXVwp4LVNCNdHuy2iHQJUD0o7Ylt
	f+yHiBSQxI7Mg9yG/KfhchD288Ai1x7VdSaIMKYkr3LAynaKUnsyHnHVGAZGFY2KY3xumQ0iHsT
	Af1E4lZLyIr3h8RTNv71cNFq/qIsPPDsarQioIgppGVfS+pn8EbHKxVbzs0IYdKFl3KggL2R8Hf
	nKIWDw7cb3GjoKFG6DEpj8H0homoqX6tdtejN/jV2s/szESLgbU7HunQKYhFZc59pC1y8qH//Km
	FTR+3RbftnwHT1SCktmZwHHyr2acuQVdu/MA95QkuS1woqDrE4mJNaGgqeZNhAPsaOyop1VURz+
	2Wd2WNbyjPCBFW/Dol81DF4o1Jkk/ufusP8FlnBfKcGi7XOmRZVVrMGct8wLbKRfpLYekg==
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr46356051f8f.32.1798669880316;
        Wed, 30 Dec 2026 14:31:20 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm56762549f8f.48.2026.12.30.14.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:19 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:50 +0100
Subject: [PATCH v2 15/15] clk: warn when a child keeps its unregistered
 parent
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-15-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1033; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=UspSywDX+cfRLGEQlM+eNjln4odrP6oXjcoImTUDV5E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVITt8erqScvjN0o/40jc/mPJ/+3HAuKNMps/Paln
 +XQ26w3HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImD4jw0U14c+X6sKe9sVy
 F911ehO0IOXntYIgyzkHJZkPnRDT28PIMKVpy+2JiVHPNdcdkpz0je+x2FINq75u6wMn3N6bmy9
 4wwcA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_unregister() moves the children of the clock to the orphan list with
clk_core_set_parent_nolock(). This can fail, for example when the child is
protected, and the error is ignored. The child then keeps a pointer to a
parent that is about to be freed.

Give a warning when this happens.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 032de2731408..c5e4be1f8910 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4780,7 +4780,9 @@ void clk_unregister(struct clk *clk)
 		/* Reparent all children to the orphan list. */
 		hlist_for_each_entry_safe(child, t, &clk->core->children,
 					  child_node)
-			clk_core_set_parent_nolock(child, NULL);
+			if (clk_core_set_parent_nolock(child, NULL))
+				pr_warn("%s: %s still has %s as parent\n",
+					__func__, child->name, clk->core->name);
 	}
 
 	clk_core_evict_parent_cache(clk->core);

-- 
2.53.0

