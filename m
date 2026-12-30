Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669867;
	b=f7b1Ws+sgiqqIUZ5GztvyHYagI3wFdXMFctNr6h8aZotF2RU9L6h7SQUpPyxMTeHNRAQ
	 IrcU7efZiRl489tNgX5LtrwoUaVfuJ/YTTyboAAYoNorhLzZuWaIMbyHVsUY6CAMfLnyP
	 oAv0CqahKVKCoJi1DYbrkRSBcAddAWqXvfedjnWgy7uvgLnmPIIbJpOGaf2pOTKvAkhU7
	 ne08KZQNGbg0aPBDyqS6NtRPrX5bgHybeHsDu3S581E2hnnPQv7bK85w7OgJ9zcaxybiv
	 fKwJTvZjpikrDT3X3jirShZoIruodKu3iPSEKueRPz8RbfKvdH+7Pq6jaDw3DzDFtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
	b=PPG8fDstEpAWii3MvqmZbKxK9Dsohn9H0GhTuAgFY5KWiDBN2L3RuTVtMHIt3DXr5qaA
	 UHJ7fGpWFkqy94cZXVP2HyzfmMXRULiyZ8STTfFyVr7BQ7YODK7fdi64i7V8rWPDCTJVV
	 Jru03aK5tBXdzhz1ZA1M30GUrqLoYIfCJ4PCLE8GeroVVVHZghuJ09v8Cr3PzXVVDhxR+
	 BsINEDvx3IgFsU2TaHOwrBu5IG9Ha5rrfExSaiP/WC2Z9KB60ZPNFUR80L4Zf2WJrz3/1
	 M0TQEU0URJVpzntbmnsY/OTt7tH3rU39BIFdXjhdw33L5oWtLiY3rXVxC/EBJmEWosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CPAvx+AE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED8F60A261A
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED8F60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CPAvx+AE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso3510257f8f.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669865; x=1799274665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=CPAvx+AE51ZxsU06OCBulEp/+rV6cLsk2aQLdYMmyi0R8dQddTihWp9534+PTme3be
         Vas/v7zA4hpnTZTpB66UVENTzF4AaRKlR45d33VuhjEy0XD8xrSTJ7jVjFg23oXr+WTH
         n9az4qHNyHVsHhzRuGMeyxe+OGjlakIOyiTPIt/kdTI/G4UtQrtMOB9iEj8LHXzyn7r9
         Pnn9lwbB6Kh18vsvSIbcM4ZhCDnVfQMIzgJTPlRR7ThjVPAkJV86a4aju8jWFh9C0AsM
         x5crMQtWvrSpSdWlU/jr9FeNsRsKEytRTXrHcuLodXBwzG/xhgG/WIctyvuRxud07qaJ
         QsSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669865; x=1799274665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=jwz/WxCHhZAmb9ReYIrNMCDy4bF54zQS3dkm3IFPW/sIS6sBIqzEWQGjrDC9y/mSye
         Rk7B+IJ2o/r1fhDtTHMv4jaXYig3mfia+nM5/wwqDWHU37/rkzovmsgF3qTQcpkueG75
         5uaHRQzpRMc5KheK+kT/OKCMD8JA1Dt+Obt7KyDW4GHWvBqptSECamuxms8PTUaM4dGQ
         byQrc3jpkrQbwr1vQxPJf18KfvDXBkpjGc2MEg5ZDxFLWIbwH5BryOc/sk8HCJyNcTpa
         sIlPoJI+RRijFw4sZ7eXJsvCZI9FtJk3NcmBRgabb9hMw1uBXe8qi4th4cJRBx2bpSnl
         VffQ==
X-Forwarded-Encrypted: i=1; AL+hErE/HyDD6zoM37o5Mo0TGt2EY1sUfyD+7X3OorgQ6YLn6Orv5VjE2wL6hgCUf6dCX8BB3YRtE1mn/AQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9/ZuJGPrZGUEUCuETxM7K+fTBq19c8NylplN6A+MYzFCXQrMD
	0MCyid22Qg+oqT763VOLZ/BWDty8e8puPOFStNlAlgoCGNmJbqh+WalzhwVFsFSe+B8=
X-Gm-Gg: AZFdTZcRTxB9W8BJDxyEcOR86S/1mm/prH131md+o4ynCvnp/VEC5j/Ty2o5FGlHkeQ
	RvPysetSsSvanlyzj70i8dqg+GIZGXSPNThcSud/tyZT5PK4tgfyIGllwvp3K8tBTqJs9p6Ig11
	LpTZH9YGvFKfB9EPbqt0yxdoG6YtFpaFHZlB8kiiVu2efCMbJ65C6jMOVzdKXhvhG1rqBlc4h7h
	mTntbpxpEuLBfMOEla59FRPhO2JJkbgzvbA0exPsdfY8PLkeES5VkNrQOjs7izJOOwlwW4Q9PXZ
	Xlud5kestIyB1EABtSYlxFJH05bHTltGKuFrwD20YQgVJ/FQSnFBsXsZcuKUwLVCw01Tnhvbr/N
	RBb7xaqRtcB/lW1xcTg8Zf7UIdVUlnTD6rcU4pMYxysYflHj7ymNdtLyqxLHVt/rK9aigpArhwK
	Rj/X/2yzDmjqNrGxFZaeuyGWJzY/a+J+XwqbYBUXZ9ST/NEsZ9sDlurTZ3bnQPoJlMZP1mGIyvV
	+k4PMmqIJAbTpky5pQTGnyxZqMUXWksNHFTKM6dfbuw2ayDwrWTjrU028nI5ahh7pyR8E6illa6
	9GKMhbme2IvtAzlnYJ7W/KVjLqldlas9f6gj4UDsG9JoA0fEdqbTgrZ4uE8FRg3JCUeX8GQMhR4
	GyPMVGCgj9VP9E/ha
X-Received: by 2002:a05:6000:2301:b0:4f1:502c:cf73 with SMTP id ffacd0b85a97d-4f1502cd1a1mr29658584f8f.0.1798669865143;
        Wed, 30 Dec 2026 14:31:05 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7711293f8f.57.2026.12.30.14.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:04 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:42 +0100
Subject: [PATCH v2 07/15] clk: do not follow a reparented clock in
 clk_change_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JgZG3MPIzyje/8O7AN3Nl6OAwIv8FibaowT2WTLG9F8=;
 b=kA0DAAoWrRk/eyua5RcByyZiAGs1hhmiSPBeNvTPry/qzXOnl+fIEBCHpCCOw2TqDYGXaJKnp
 oh1BAAWCgAdFiEEfAt7F+4ZKvSalyzbrRk/eyua5RcFAms1hhkACgkQrRk/eyua5RcyEAD/UB7U
 DbsAMvad8s8eLeauSd7z/vQxcRnRf7GId8OP3aEA/1HCx+/aLNDlBytwc40pF2GxLXvK/Ev21sh
 3D9n4juoO
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Some providers change the topology or use the consumer API in .set_rate().
This is wrong, because the framework is walking the tree at that time.
clk_change_rate() uses a safe list walk to cope with them, as the clock it
handles may move.

The safe walk picks the next child before it handles the current one. This
breaks valid rate changes: if the next child is a mux that moves to its new
parent in the meantime, the walk follows it there and skips the remaining
children, which keep a stale rate. Pick the next child again after the
current one is handled.

This still fails if a provider makes both the current and the next child
move. The offending drivers need to be fixed. A plain list walk is enough
after that.

Fixes: 067bb1741c27 ("clk: prevent erronous parsing of children during rate change")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278502@kernel.org
Cc: <stable+noautosel@kernel.org> # not seen in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index dd86e078c12e..5f1c2a8ca3dd 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2549,14 +2549,21 @@ static void clk_change_rate(struct clk_core *core)
 		(void)clk_calc_new_rates(core, core->new_rate);
 
 	/*
-	 * Use safe iteration, as change_rate can actually swap parents
-	 * for certain clock types.
+	 * Use safe iteration, as some providers change the topology or use the
+	 * consumer API in .set_rate(), and may move the current child. This is
+	 * wrong: the framework is walking the tree. Without them, a plain walk is
+	 * enough.
 	 */
 	hlist_for_each_entry_safe(child, tmp, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
+
 		clk_change_rate(child);
+
+		/* The change may have moved the next child: pick it again */
+		if (child->parent == core)
+			tmp = child->child_node.next;
 	}
 
 	/* handle the new child who might not be in core->children yet */

-- 
2.53.0

