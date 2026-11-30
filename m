Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062390;
	b=4tVSAVNdC7cXpu1UBIkrHwmg+llJcjAxyxGauRJAybSXcW2CPD2HWnvaxjHXK9xnWeuU
	 E9Vh4iW/gMHv8MKeLno6ISqQnDqpDtV433upn68QtsoO7oZ1AFTHTHB6pLYRseZyOu9Sy
	 zWTXfzvuOjQQDCaK9e4ixL4jbLbnjNcVPkDAD0HZV6DXL+KQ20RSwKHfYjncgpNMVmYCt
	 aDOnZk6FsI1V7TuTkKaLG0o4hP6+0Ap/uVVyUI0LoWFMMomgi8Qj6/JIbOhfhytj4XCy2
	 DDbTBWiI5A6Lc3JxskBszCbPo3JNDAmR3xKd23Csr8maICzaV9Z+KVDq6WGSSku3YPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
	b=Jk2QcH+mIbeK9D7XiMxn4N4YzVHhdvyf/Zx+Itm0FXFhBNEh9ZBy2mKMmNYR9of3fDXM
	 UNbl9tuj4U2VaAzPi4REuVmwYrcaTXR+Yxd/5zxLyg6tGExftTrzOpX+tUWHXTDv2AcTX
	 zCz8pAoAvFLvRpo1la62oxaqd0r7Nz1DeTRg2Wz5mBLRz/HJcgrbNOHmhWAeZeCeGZpIo
	 vKnwml+EXtSM2QJ4cLJBWDkBMhtXmGQMVIKFffINElo3FrNUWfKWTUbvVDAF7ZDGLYwdo
	 lTo/ZKLdo5A4MMgznie1cOt2iA3Qrl1mk2UhmqLc7tdmue+v3UYxC46ws/fFdgQdzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHX6LR9x;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B702B606A325
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B702B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHX6LR9x
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so74760865e9.2
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062387; x=1796667187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=VHX6LR9xALSc80lKEun/rDIc1q99vr8STTmp9auoKJ6FcXJyj8ly5n3UETxS5owJV+
         APpDS6o4wAxa+S01vzdcwyEXS1/M+O4yRbbtHJqgmX36/Vd1R6oMbyZaPDbEZIDmDjLc
         LS07TjX3Ap9yU2z0iot3TvXPtwgjYNlB04kKjKtEe7tH9DXzLc8BLPyGCZhxicytjdGL
         dKmyg5DidZLO31iZJ02mJB2GWnK7wEq84kzl2MuGxwdfVNLfNN6yow9pJxkuBuGxeuV0
         fu1sFzooRZnvRUKjmoMc7gAW/+9pUwX6dwownFF8UicCBR2HuJrr7t99UqJJagZOp2fH
         Hc+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062387; x=1796667187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=Oy0vVsbOHBErZm34HB77pVpxdZByzOa2ZOTyQzpisIdk9Q7tiJQut27JRWBta99xcW
         V2jv+a6L2p9vb4W75CJuX4q1n10paYotwBF5HrEocM4htuDcYQBa+jW0Wg5xWncnFzOm
         q9AZwSHeveQ7lMhDVXcl5o1fy3h0eHsgi5i0MdQiqQlJZAidCZWWYMp0TWTYjQKPtfsp
         cu74BKUW/siNkuVezwZsRv7lsrXvS4uo4c20GS6e5SiOTT1IyL5gFcn8hiVsLI5aYcQY
         Xd937rbsr8nTDsMNn8YNsNdawFmp2BccPAArlLLFWW/l5ooYogf0qusVbhH0f+wLqCtr
         p/qA==
X-Forwarded-Encrypted: i=1; AL+hErGTPan1f5j3HtWROTprvDevYyjtupHgZRjpkqSzxYLksmN3kvkKbzv3Q2x1LQEHiBNk3jUTpj2g+3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PjLb66FHwTwOdwo5/Z3nRkDLr10ZhZO26/DZHWlim7suPIVDT
	SeuvC6NS26HoCGhFSURPLj7TwFc+S9N9gxFOpSYedzRsYIg/N2Dgjuah78Dsfw==
X-Gm-Gg: AZFdTZdSqZnoNwXA1tCMYJMKByTsAzXaeT2PfbyF7L6OZzNWx+xRctLwSawwhPEUCIg
	gAI/GZHNE4gS0Td2ZiYSVWfkmlMqGVqQaEE5vARMGhg/u6iY4ZwZRgAB7qAhqetrDPlfKjNZmcP
	mcjGg6SCUhs5pvBf36UTLnkZK6Yn8f35+Wqw6fQAmZIkyoIjLXheN93bu0Xxk12i2TzJObAnZwn
	jZH6TkVXxNjeKMiB/WCGOW84eFpJnwwXKfAzzo30oN1atl78vBvkoDIYF/nMABQIMWLmFa/N1NV
	u8H+dLWkh5pT7SEUL3y4VrKOpaENQQkvX5iKJCGIguYFbUrZFXvJ3JD1gS6IygSneo5Vfc+st68
	KCCtiPjLwfvk2HBVXrodNwp6Dr8Ej3H7UkYPS1BVtQVPuua1S0asqzKGj7koJZhDi/disNat6uE
	AHaLyj116VaeIsF4vI8mrKSC1XmmuhjUbBqMB+iKuMwNhSdcX2VYhBLyByjz+raXmxaW/HoufTg
	tliUCXGYweMS/LkMMk+c8ex53q3Gb3qeoK8MdBfBRM+EfwJ1+j7PitCM6p5kDHsxkCkLlGDBYC8
	fy6EhwEgq4Pf4TdsmseaqIGqHe/tfxGKpfmIONuMLi16qRDm2r3axgxEds+3g68Y/WImMxDdrtv
	+AlAYrauqStx5s81fExKoXqWSR6CbFexrIrc=
X-Received: by 2002:a05:600c:154e:b0:4a3:59ee:86b with SMTP id 5b1f17b1804b1-4bb887c3b63mr713144265e9.4.1796062387017;
        Mon, 30 Nov 2026 10:13:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:06 -0800 (PST)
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
Subject: [PATCH v17 3/8] clk: en7523: don't call PCI clk OPs for early unprepare
Date: Mon, 30 Nov 2026 19:12:48 +0100
Message-ID: <20261130181255.693022-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

