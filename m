Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680086;
	b=ZfOd7ypBO5OxQvZFEJ/GXAt5zy/TaSAIZP9cqkExlCcBjIcjOWvGzUhkvPvTajA+alez
	 NxHrzZfzq0f5xDm/iJxOUSGaG5DWSzBpwR9dnCG8GQtVv/b2aFNOuWEAxzQC9RrpDP0jq
	 lRfyLiB3ijc0GIrYnAdowqNZSlkPGdBXKch0hDJJkd6NQyosqZCAA6rW8kXFVlN32Djl6
	 wh6LWcsH1oXwRNK6M6WKBMwlQyUofpIHIGCVvpmTozfI5vjlMwHq47biJ/aSOWVulPryD
	 E8qqTwm1egW90SvKcHCrzj9hUh2KJWeypkGH3/vhXVOZkCdMXbKYgNuNPFzmex3RJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
	b=yBCQrOfVgo7evmghptYV6VA7nwmwGjJoVG+O0t7c8dUKcclA9GsI7c9/xb0EjsKVls/i
	 uw19sltki4NRaNz763083Wef4oSU1letTwwIuwbQo3AxzLKBDSpK1rpMV3L4AiQ05AyRX
	 fS3wHOhHLofp0Eacm5EkZItW/bw5rIClhr3Rgmse5UnZ+2fWmPO2Qexw8RnLOfi+4jz2v
	 KqxMe0hYWz7V3wsy0HLupPjr4SxrkgqqVLgdbWckdJRpP/hdAsgFMXdMxnnmD7NmQaQmh
	 zIkUW3ge7RBbLiyhmDqb9r/ZBd0dIMq4aGhAexB2HGvR3r/2tJyI4IKgJcD5dHJFM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY7XOhNV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C7A606A334
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 21:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C7A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY7XOhNV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3943506f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 13:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680084; x=1797284884; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=eY7XOhNVzhiduscDjptIpk52FiJO/qwU0LmlGLzTW1wRk2GPonpR2OISxr3Pf+HGM/
         XFGBALPgbtNlq0fkYkavea4pUEUNk9kpDiCzKyis3Qg435vYdvXGpKsC1Vj7wi4v8GVO
         skflgrPyjqIEa7YgpIBQWvEZqvAPuOf38cMpaFGMXemktinquLVRDf3/vgB/v54DeK6L
         5wYHUntK2dm+PGWVaAbyMPtzfnIL0CnqMJbq+7Agzsd0C9AYziSZR4O4bN+5Lvc/6KSw
         0Jz5ajLH+gOIeww8v0p844sFSyU3f1GylW6LP1xMWoeYLb+V21zOgkqGMnky/VlhazI8
         Nyxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680084; x=1797284884;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=gsRypD4i63duSOgumpECVOn++WGYqVtD69yQJOHW+/f3WYn/fMKwf0b7zGT1pjlBEQ
         ict8NpORiXez6WpzNYODeiwQW6wt2j1tyJk5zL972cYB0eIprtBpgqiMbyRbLPWgEmfb
         LBKctjTc6PT3C8xABF02nrEbkB7b85OOONVJFl021Ab6l1biBNeGbqnen16Mz2PBgpla
         x7F4VMIWxQJ4vG3dAwTUaiFOiElyZShDb6+VCI1fxQZ1OzCG5IhU75PrnRQHHPU71hLR
         3KGt9r/twJqHlHPx9VMa+6RMGV3rbkL+ryder0sN+nOWUna5iku/HQ43+BUgchGiuo1J
         WziA==
X-Gm-Message-State: AB4q+uEuuhWH4uvYT64tiFsMQUdIU2913aLqoFBoCHTP2Ed2nEBHPzWJ
	9jpvo7kf+nqTUHwF5KZq93gaxW19D9O+s/5K6sroMrrxbceiC/zZaxlJ
X-Gm-Gg: AZFdTZcZ60i+3QeDN/gzCBGzu2fC5U2y8mN5QXabXL0qww3nbwUM2XHgfLYttwsHrpa
	Mn1rpkMb08875JXLt6QALi+5jVZOifgAU+Eof/h4XOcMyG1Z37vcHg3Pr+NPuLpKCc9FQ3pKYru
	zzapffIS6x22NLk0ExobW+x48XLdkRqb1Ff0m+z8tv2zZQj6LcHqbYzFJCACp13j7/v8k+d167W
	OoZe+YZJSPDRS/s9xjX9yoS5zTi6lLSMfsHgDWAryxO4JdilwmbZadicxZaOeOAXfP23HMtsvWi
	Yja1llspTnftWTa+lQHw9XU0sZn0+8udJJFY+is/pN9R3VyawYXOPKU6RXsMkx6FPUl0Yqwtz+8
	jfA2hZ45/vp6vbbUaeiawFeMa447EG8dP3LKKD5ws078tb5BeP1vvgsaqCbl+ljiYjpnsySzpT0
	IybYzABXsvgS1eg8/nEP3mauXvAxleqqrLup2Nkv+2XKFaLUhqixTahPgrzQK1clo6ZECn3Cc/a
	llkH0tZ+tmKHAvbn8MB2bQAFOIk4tGO8X4OIzrE2NrQo1HQom0VZcDVJ/eIJl/hrEDd5xzyiGWy
	hJZZZQW6lknqeM2J9gHA/aXyIeukddsSS5jfpX+6kUZaE9GBYD1INmVtj0b14jdM/bis7Ju0Bw=
	=
X-Received: by 2002:a5d:6f1b:0:b0:4a9:760f:1832 with SMTP id ffacd0b85a97d-4d1ec16d4abmr23251802f8f.45.1796680083670;
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm29207381f8f.12.2026.12.07.13.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:47:57 +0300
Subject: [PATCH v2] clk: mediatek: Fix memory leak in
 mtk_clk_register_mux()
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
Message-Id: <20261208-clk-mtk-mux-leak-v2-1-94586f36f797@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNzQ6CMBCEX4Xs2Zp2BamcfA/DodYFVv5MCwRDe
 HcLxpOHOXzJzDcLeHJMHrJoAUcTe+67AHiIwFamK0nwIzCgxLNCmQrb1KIdQsZZNGRqcTESUcp
 Ep4mEMHs5Knjelbf8y368P8kOm2drVOyH3r33z0ltvZ9e/+snJVT4IB3rOMFToa9la7g52r6Ff
 F3XD8xvEETCAAAA
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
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

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
Changes in v2:
- Add the missing Signed-off-by (sorry for that).
- Link to v1: https://patch.msgid.link/20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

