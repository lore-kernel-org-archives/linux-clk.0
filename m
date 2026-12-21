Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860680;
	b=JCyIxqmx4ETq93kGi326vjn9zU9zhx4THzmgQiNsRZSiwxpSbbgDyQXkNvtAYSiPa25J
	 iNOMdOnrZ2jzoxUI3tiZ+ldPT1Dt3NeKS8qoGGJ6SxkqDhsmh0INA77zQx8gO1bXjl0JG
	 8Ibkrydln9C6isBHBJbGidzcAOkpQKq4WTpyKqGOxMKTN58GPFdya3A9UH8CsE4YVi0vu
	 tnVcpZR8UCDa6ysnCBUt0M7Og8Xy1CmlrYm8FYFvCykBOxdbEQ0l6gw7bNmU0XHRttR8K
	 BpY+5Hl/nqcWlaDBogFTSla1CYOwC4NiltlXRxiatZEdeKEevJbJPLF1gyy3N9Lm7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
	b=X7PwrlxQkX6WrlozZWGxXM+paB5OqCLJk2Ua08F4UP2pcxrRf7DI0K2EmuWpBTVUz6WC
	 217i9396H3Xg00QYDKphIjjEpEnmv26CFqJPgLUM/9uu402g+/xFgMtaLHv0JWaOjbnok
	 TZsT8c1qcX5KlJhRNQvqpI8Wg0PVp719+rJzndkHFQhG4uJ83X0U4VEmpi6yIYVTzobKr
	 UMIC/jyO+9bX15C9mMmU+DFuMrJrpkN0KQSLRFqZP+wOGRTtTn7bWx+a04A2GwU4+wrT6
	 iNgAMi7hqP5Rgz2U420txLQ3tCeTh9iMrIoAHtISBmaCV2IAWx4B85cMHRJUWB5ikrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyxDmhB2;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DB7606A692
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DB7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyxDmhB2
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so5474440eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860679; x=1798465479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=RyxDmhB2LWLjaBlwoqchKxIVtFFk0IfyHXHZAbmwIhP4L9doDWwCNFyWfGJ/2N2Hnq
         elk1dtZHIwaFRumvRXatJFhNYVeVYwb4VCgqqoAQkL1T6MkY1wV8o1QaBIcd/9Zge7VS
         TXkrqjTG9TpHf1NRvbC7tYej/AIjD4EBRqAJrizw03o1/wN245Ky0Q8xCZ74ZKqkXCcJ
         BjPz2KgjkomegH7TWPkhfEQCP5kdWRWgWNS26h/1s+uAWSnmP7AIixa2zFf79xwmXnrX
         MmXLW/tIF9JJw731RQvOLJwmdI0v1WFAJVQq1b/784TtaMMkQrwzzIplR7J+t3A6hs/q
         Jp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860679; x=1798465479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=R1lyk2jfbV7EtKQf5QHT+Jrh+PvN2m8g7XEWdZiiWVTfpravK3Kn/Ua50a9Khj19My
         6UKx75wzYr1uwE5NwX+s1q/W967QfaGsqJbIietL0Gx4IMCdKXZ29fp2amuLs4J0RUd0
         bSE9qI2znXJIenpFN66/0e8bj134kD1UGpRJCYzF4cFUEIcZfmbFHNlCS8v+3RZS+6ir
         QmgpXnW6b0eJDJ5BF3Sp0l1utFo0eZa6T2Ybh/gJPMGxHQvdNnI8hWQbMkD2AK1G6Sdc
         S4BPHw4X+Aby/t730OthCpweTfqaMC3BmuGv2qIFIfBc9EvEDMGIDN9q2JDloU1qisXo
         U/6Q==
X-Forwarded-Encrypted: i=1; AL+hErFvwbCse6pcjN9Ri7v+wpu3vw+FDmEZXT6gOH+E7/b+eBB6iK8gLvhm6TJv2LHm0VO96e2F+HS/Jqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbqNsLUX7LtraY3m5Cl7LlN6tBrOiR8UnKz7fbEVzWkvfdpHuy
	zMu2eGY272bmeari71skjRIYux6Ajyg7jC+C+HmuzOdixXGKjtmXJWD/
X-Gm-Gg: AZFdTZeBiRUVKJBfBDhsGjy1QaiteMWZTsIpadQyHWi/8QaLm7HT15iXqglPlZwHU0S
	WRkwIjBlFi/SIPQXU273Pi8y5nJm3MaU+BVx5PVYa96bBXs4GkuWRWgY+DlMYKQFPIRglng3Zi1
	396WVwQgROCujybDGkIQgMfnzvtcYB1zGI3w6VFtJmHimRqsFSfDGWLo2CP2d8TXUrhopVrJryW
	WeiiiIrVEAAyxwwIXHfIATVX/WWJcXqZOGgyehh9gF8qFm/VY5Nb37bKGLLtvDLAaYHpKT3QSy3
	xPx6hhcdPhyyjFQPz0tZD2LHbTpnbTc49WgbNew5sB1zBLzmIh4Dt5qNXA61h0JEEme3/T366Ba
	lctxdSF3pfAPHkIBys/+Djff/rE9utTXR793V/TscqaV3cbYB6VQRzlWbbMnvUTwnGkcK08QRNw
	3wJWIjT7tRlf1hdBsi1ajYDEswIxUNZZ9pdVef7npX8tmPu5gdPw1/YMGLP025e0RN/1kTMaGfb
	pL888RmvorIbD6xubJNcdkSLa2FPtaBVyIw6XgnAW4gcNqtowdNMtdbr9ElC4R4uc1+BsCOrAYr
	1NiRoc0HThqFbpFiUwirrhKH2OQclrTkPh1iDbKufkJFH/36Z3vINMkrncmpF3g=
X-Received: by 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr10683542eec.17.1797860678621;
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 04/18] clk: mediatek: Document populate_children limitation with pdev probe
Date: Mon, 21 Dec 2026 22:43:48 +0900
Message-ID: <20261221134402.3672780-5-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Commit afcec47eb847 ("clk: mediatek: Add child-device population to
probe/remove helpers") added child-device population support.
However __mtk_clk_simple_probe() passes pdev->dev.of_node rather than
node to of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.

Passing node to of_platform_populate() is not enough due to the
argument type mismatch with of_platform_depopulate(), and addressing
this cleanly belongs in a new tree-wide OF helper rather than adding
boilerplate.
Since no pdev-probed MediaTek clock drivers use populate_children
anyway, simply document that it is for OF probe only.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 1628f073eb29..8b3d01bbf8e7 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -264,6 +264,8 @@ struct mtk_clk_desc {
 	unsigned int mfg_clk_idx;
 
 	bool need_runtime_pm;
+
+	/* OF probe only, do not use this from pdev probe */
 	bool populate_children;
 };
 
-- 
2.56.1

