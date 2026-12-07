Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680194;
	b=1V7fanc4zFjxGYjN6rrnQc9zuIsSJDqDdxBdt8JBtLsv33UU5Rca2l/YB+HVJ2g3Kn2f
	 ZYygAMdZUc6LyFpb7kl4kwzATjFESlHG2XnSwx9SekFUnECttKL4hLPyV46kk72qXdzfd
	 3osMHYKiN50bhaceTVAjJRlPYZuh6mmxMb/EF8mzjMUconE4Q8DV/BWv3R2+YFPMVkdA1
	 oHkl339V0Rqs0oO+KHyUVCvHP3t8MdI0rfublBPhkpdPklN+izA7pthQ5aWM2GbugmLVl
	 WnmiBkp0vehgDHJn6Ydp8+6qe1WBBAvV/6NPLrgdvCRRSr/1wd2gwzLoKrEsFp7j+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
	b=MiVyK0L4/Qwg9r9LhJz5qYG7WbREliASS18C4iK7wOXbYMj4xd/8w7Ja11mnXFbgYxrk
	 CL0if8ggnGqCvisClCEPNALlUWpqHHTaIE1YIVaaXHOyoP9OpxdphjZnlkTphP5MX+Nhm
	 F70KSAw/9QXi6ZPv/yzARVedbCkIc3NwuuMmz+ehHjcCW9610uMSW30Xqg5p0ktwLbGrA
	 nDAzzCnb6/vRx28zsobn8okf08DrTVypdI8Oz/yElkZfun+DJYXmMlojv35i0hE8UqCgR
	 TB66HOmJLqVke/j22L8TJrR4oxfX7iJxLQSiVcmirY/06D371sYA7ezn4pO0zTKT/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYYpWg+X;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC2B606A330
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 21:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC2B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYYpWg+X
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2678629f8f.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 13:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680192; x=1797284992; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=KYYpWg+Xvp3CPCU9th2REK6eqmWG+yalAhdh/hT1nt7bfTGCmf83HAG56G80ea1we2
         sawAo/N0lRgb25J9xJszCWwW3zsLVyslsabJKS5NnBthkWlrfNeuTerJMeW8S008DBBg
         zjkdGXaneNFwadJNiTu630EEHtmp9DkxybJZjq8EuCkZBIh6CwfU3dkRxETtQiAweXWC
         vSZK9On/5gcNolXLP4AXcB81xZPmGi3WiE0gZicgYnSzFlzbGuajVe/xd8WduErgaFJo
         q9WzoNGjxPYA/v2908650yvzscDu2Cpxiu8EW0PH1KSkkzJReuwOul0/EJ7+299TFkB0
         NgIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680192; x=1797284992;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=k+6gd5yTkvt3lGKAYG6s5EB2CuNhvKSYmdPTzVfWPIW6GaqhynOn+F1XTROb9NL8fl
         8G9VSoiadckLXSDEqV4aob7I0vwAgmWrpxCsx5zrJUc6swoYd4tBTOk9KRi9r9kJj1p9
         7x1rGQyUDL8HLWzRm9DfQoiLEIe8fMrJb8sD0SsHZj1hSUorKKNf5R/J/uD4nyBn/DJ4
         6XrO+oBEOnK5slMLT3NyJdY1HJbqpZq5i4u8si3gGDik2GsSuhzU2UyHndxHXzS/vHpa
         tAsNy+2teMC3xf1fp9WKSfi7Stq5EwSD0WrXngY4qsTE/jY6B/Yty2o42mcZ3QemXheo
         8wdA==
X-Gm-Message-State: APuU4Z9ZACLdlnO0zBX2xCEGgl4hEpnowI6unPDrc0VmWhingFy0KyN9
	TuY5GHrW/wtau0boHAy84FrAs1E2i89SYWUS2HOv5FSjHhiN32Afda42LmnfXmrU
X-Gm-Gg: AZFdTZcOkhPlVGwuKR6qt2QNm6tAQSYJmICaN7k98BMG9dBK3dXkro7wUnFf+Bwg9iB
	6SaJXC2x26S9+lEFhvnQCFKzUY+LAyxOu9iYtrqXh20hsG1b0SLCokKok6dpuQaSQez0Si7sREB
	wDSqpBbACnyyqxFEgu72yXr4fA7bA4I5jOATM4pCdm+/Y1NGyc7Zq1yjFG7OYJW2VM/1saAvJ7A
	Wyeas52++iW1gTGEbNVnlaURa6Y83W72uAJy2EQDKOnx6fEymQAS/ZJZfbzjeZHS8vmnbtEkor0
	u8EGknPst+el5d3XyoRLhdkUEb5Hw1oZ0o4ef1BTU9QOJ6oUuRUMRfHbLP7J/KF7akr216Rt9aR
	g48Edfi5o3r0TKKnJKKhWEeQmZH62MMW2p/86GCcVJFxg3ycBxLTsyh6tBi2RGEWnc5E2gSlI3R
	xGYadJt7fd61bYtsWCBv4CZZykfZeO4gKkrT762s4f9yfalZsTNs2zE+GC0J5eFSsQWO9NfOzE0
	Wum0AhIEBxCLRgsE3jZaRfdvMHt7ujKeERA79U/VrCXS31p1JmAxi+UkMZnPYPNI4rX7JjL899M
	jTYN6CR0mzHnhdchaw7+O8NbexbthWHb2FDa9tKDfZ83/zNN3CetyMyBACaT4H741UmNK9Of
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr251492905e9.7.1796680192216;
        Mon, 07 Dec 2026 13:49:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4806265e9.0.2026.12.07.13.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:49:51 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:49:48 +0300
Subject: [PATCH] clk: mediatek: Fix module dependency cycle with
 mtk_clk_get_hwv_regmap()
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
Message-Id: <20261208-clk-mtk-hwv-cycle-v1-1-6a63b079d5b9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWXeSlgWiVzEu2nFqx1ZsAFFDu
 HupLt/i/wyBvXCAk8rgOUmQp6voGgU09e7GKNdq0K02nW4PSMuMjzjj9E5IX1oYrT3q3hBZHgl
 qt3oe5fN7ni9/h9dwZ4r7CErZAJ1ojqt1AAAA
X-Change-ID: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

clk-mtk.c calls the registration functions of clk-mux.c and clk-gate.c,
and those two call mtk_clk_get_hwv_regmap(), which clk-mtk.c exports.
With COMMON_CLK_MEDIATEK=m each of these files is a module of its own,
so the modules depend on each other and depmod fails in modules_install:

  depmod: ERROR: Cycle detected: clk_mtk -> clk_mux -> clk_mtk
  depmod: ERROR: Cycle detected: clk_mtk -> clk_gate -> clk_mtk
  depmod: ERROR: Found 3 modules in dependency cycles!

Seen on arm64 with MFD_SYSCON=y and COMMON_CLK_MT8196=m as the only
MediaTek clock driver.

Make mtk_clk_get_hwv_regmap() a static inline in clk-mtk.h, so that
clk-mux and clk-gate no longer import anything from clk-mtk.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Fixes: e504d3bdb3d0 ("clk: mediatek: clk-gate: Add ops for gates with HW voter")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The MT6895 clock series [1] adds a third caller in clk-pll.c; with this
fix it needs no change.

Tested by building arm64 with COMMON_CLK_MEDIATEK=m: before the patch
modules_install fails with the depmod errors quoted in the commit
message; after it depmod is clean and clk-mux and clk-gate no longer
depend on clk-mtk. Also built with COMMON_CLK_MEDIATEK=y and with
MFD_SYSCON=n (W=1, no new warnings).

[1] https://lore.kernel.org/r/20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com
---
 drivers/clk/mediatek/clk-mtk.c | 16 ----------------
 drivers/clk/mediatek/clk-mtk.h | 18 +++++++++++++++++-
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f4c4a11724d7 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -731,20 +731,4 @@ void mtk_clk_simple_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(mtk_clk_simple_remove);
 
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
-{
-	struct device_node *hwv_node;
-	struct regmap *regmap_hwv;
-
-	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
-	if (!hwv_node)
-		return NULL;
-
-	regmap_hwv = device_node_to_regmap(hwv_node);
-	of_node_put(hwv_node);
-
-	return regmap_hwv;
-}
-EXPORT_SYMBOL_GPL(mtk_clk_get_hwv_regmap);
-
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..c109299b9a88 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -10,6 +10,8 @@
 #include <linux/clk-provider.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,20 @@ int mtk_clk_pdev_probe(struct platform_device *pdev);
 void mtk_clk_pdev_remove(struct platform_device *pdev);
 int mtk_clk_simple_probe(struct platform_device *pdev);
 void mtk_clk_simple_remove(struct platform_device *pdev);
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node);
+
+static inline struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
+{
+	struct device_node *hwv_node;
+	struct regmap *regmap_hwv;
+
+	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
+	if (!hwv_node)
+		return NULL;
+
+	regmap_hwv = device_node_to_regmap(hwv_node);
+	of_node_put(hwv_node);
+
+	return regmap_hwv;
+}
 
 #endif /* __DRV_CLK_MTK_H */

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

