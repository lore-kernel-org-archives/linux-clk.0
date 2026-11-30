Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001949;
	b=2iphefvA5zyfBtVeroaU23Ru5v57BOGj3qXhilunQXQEJLzjeUzRoVktoU8NrULvJ9vp
	 4hPF4iK1AsKx4v79Z0t40JIdSewJlAjPayRXLD4WdH5haRoilcv6wfHnZLj0fNOG7VznI
	 OaSzYu6E5C6McTlOlqllIEnYHs+3029+0YGFexlt/A4FKyPDXVq8tIx4bC7cfnevJpiMZ
	 W+JfabN4lOjmE3USpGSfmSOQDh8t4Z2xXvUtMpPQ3KQ8Kz1G+U8s5o+Me5vLC9uk4qGHu
	 SUi0FE6P2lgnjGgb7L1TAHMNgyni0WZvsC9Dsr8cOT2QB2Snrl6vgBcObD+YYmQdvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
	b=mXFjaO7B2xO1SYb6IQO1UzDCUDsNMqkdlL0CpMPaAkRUbElANi5ioguzsMLGHxsufNaD
	 kxutnajjLNiHZS6jRJ2xjGv2sjGXWbJrQMbtNoCN669kOxleO9BpOMM+cfdmhmFpDE1QR
	 S2YhPaOqFicOHG6Fnf+GW3PnSJ6MNpNOxUCR1tcsS4HlaeY4RNbLEW8YDVOeG8WkvMEL1
	 adY2upTSPKj5c04ivNOJE98//47E3BecN4hNEdN+fdpvbt046x1fJydKuK/VL2G05FV8W
	 SqlAa5hF0bGZwl90s3ec4PN2BJK3JLqS6Eft840hRC7UDf7BtSGlhO/1IEJ7eP62d5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwxtJYqt;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE7B606A336
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE7B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwxtJYqt
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so8741134f8f.2
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 17:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001948; x=1796606748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=zwxtJYqtoQ6gGbpaAbljdtDuVGp7Fbf33pM60DpW3GHwFtX8EJE0gKgOLhma3fePLE
         gvjieNqbvBS9EnhSeuFUaBxvtljbvkeRKHsvsISrbh/JQ7/fGhPrF354g8LgN80q6zAc
         IH6SN4S9Yw4EUmG5v4zPqNkpcmTBPa8/EH4fGWcq9kXE7YBM88eVI4tDc/jUqQOI0uja
         1/tFeQE2Blb7dydpq4cU7Y5cFKqoWJyUsKj4cmaIQg83AANjhKNntn2Sy64j0shoVKmy
         YBOddfQiCu0/qN+mK6ZU7dlMZYE2uVhDy1D6UeWK9zppMU1/Ah2bLPHwCWpCPq073VOf
         e9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001948; x=1796606748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=ONhXQW2/fjc80YXgGdA3OEbVi+/pmFtnKVy6azaK9pH4USe6uUqA8VRNTh5AlkueJx
         //GHjFaHPdL8osT19snS58zhDwpzFbUV5BPDgOiMfqfHajc+iztamULqsnP0BtjRvPw0
         iI2kpcsmsHUXM1tdfCnZvb2AtxNXSgsBGx0XP04pd+KpKBhaYihj2c/+u735r/BlKY4o
         S+FVk85SKiMsYtHQpWx1cS1sPRzZsDalWrM1g141zQzGwKDVXewQupb/8YvVOACrSv7r
         PHBhaKUtrUJXlvxlIBgHt5IA/6YLL6+8zHoBXKfZ169rab97g2avURwg2GjRE0rnxFOz
         sJcQ==
X-Forwarded-Encrypted: i=1; AL+hErHccWn7vUrIWx60+6hDx4Y3bN4itvJWw0YVkaT4+xsiHwTsdwKrUbFGcZLjBVsXXEq/znffupFqpEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4DTclz6R94FO116Uv+2Lq9DjSE/07VCpYuw9lkgWGnkPhMjWz
	zzKcTgYdt0SLb3sjo3l+GlSfKjTYh+7HaUQam4roIgDAGsnvT9CrRmNm
X-Gm-Gg: AZFdTZeZ0yXRLP93Cnl1GB1VcUUa/op5jlp9f7DbLuq4hxRLyz1Tb6EZUvrauOJz8OV
	BycHyCOFQrKS8kAy5sBdqxXKdLHNgNiEr5pve99ooVa+3ttpGp4Xd9cYGvdeNjGQKPxe94+IS+F
	GJypQC0sc6at1omO0xi76vQuFOm9VgEQpY8eH9zdXnXi+MXCQtluliroG/8t5XA7tEPqewOE/p2
	VyKdG4B4Azoz0gcg0B5AB1S3mr75tybOBWLbtYEakdh1fMvrsruqjeLzrDQM/xEtAgYO5ZacPrx
	qqgQTHLCAcqSdUdnbmb7AiQkjlr6WIfNvGZ9du/3/O/avu+GBU1gejuirwspbiB0F4H1+kWqqlh
	KHajrkhSEaXeGyyxfhukc7twr8ZkR786CgI0H5DXmEwm4sL0yMOBueZpIAxLvFog2XZT11MNaSV
	+rWUi5xF5y+wJE6DvTXuqhlTf/DVWHNJ7MedkRfGIuc/v3ODhtcMFasjiyW215/+5zqpJvTxZYv
	chyQf7vXysyQBplH/5SM/CtEodXfITcz8DNVfrHbhJDJePJ/spdYwx3bW18ZL0pNz7auJ1uCaFA
	SieeUuVOBeiu/kvwTz7eV53tilWL+IkLISEYcu0s43uqfyiCu37SU8NdgNZPKQR2fPMqWpCsCWI
	byG0uH9nFU571T/+Zu9cbCheQnJrq98ryciLCIoE=
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr62685376f8f.2.1796001947608;
        Sun, 29 Nov 2026 17:25:47 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:46 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v16 3/8] clk: en7523: don't call PCI clk OPs for early unprepare
Date: Mon, 30 Nov 2026 02:25:01 +0100
Message-ID: <20261130012507.660547-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

It's wrong to call clk OPs before actually registering a clock. This was
done for the PCI early unprepare.

Rework the function to a more internal helper also in preparation for
global spinlock protection.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index ae34506ce211..ba66ac6de13b 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -150,6 +150,7 @@ struct en_clk_soc_data {
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
+	void (*pci_unprepare)(struct en_clk_gate *cg);
 };
 
 static const u32 gsw_base[] = { 400000000, 500000000 };
@@ -620,9 +621,8 @@ static int en7523_pci_prepare(struct clk_hw *hw)
 	return 0;
 }
 
-static void en7523_pci_unprepare(struct clk_hw *hw)
+static void __en7523_pci_unprepare(struct en_clk_gate *cg)
 {
-	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
 	void __iomem *np_base = cg->base;
 	u32 val;
 
@@ -631,6 +631,13 @@ static void en7523_pci_unprepare(struct clk_hw *hw)
 	writel(val, np_base + REG_PCI_CONTROL);
 }
 
+static void en7523_pci_unprepare(struct clk_hw *hw)
+{
+	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+
+	__en7523_pci_unprepare(cg);
+}
+
 static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 					       void __iomem *np_base)
 {
@@ -648,8 +655,8 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	cg->base = np_base;
 	cg->hw.init = &init;
 
-	if (init.ops->unprepare)
-		init.ops->unprepare(&cg->hw);
+	if (soc_data->pci_unprepare)
+		soc_data->pci_unprepare(cg);
 
 	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
@@ -1220,6 +1227,7 @@ static const struct en_clk_soc_data en7523_data = {
 		.unprepare = en7523_pci_unprepare,
 	},
 	.hw_init = en7523_clk_hw_init,
+	.pci_unprepare = __en7523_pci_unprepare,
 };
 
 static const struct en_clk_soc_data en7581_data = {
@@ -1241,6 +1249,7 @@ static const struct en_clk_soc_data en751221_data = {
 		.unprepare = en7523_pci_unprepare,
 	},
 	.hw_init = en751221_clk_hw_init,
+	.pci_unprepare = __en7523_pci_unprepare,
 };
 
 static const struct of_device_id of_match_clk_en7523[] = {
-- 
2.55.0

