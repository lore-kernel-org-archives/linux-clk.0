Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429193;
	b=lSrn6xPdFeR4SEN3t3Xte5Tz8rfldcC8Syn/hJj4rHcqvBp63tPIqjNSIRGpIv2SSrFO
	 cR9mlpNtxgT3vCQZfIz3zRASy7jSgTBGD3Dk7c6+rj20IjkRGbQrUdLHpT/p2Chbn14FZ
	 f4S968/+lQPA16spGrcxivNzAu1iunAqKLPPmpAAMVzi1dTe7Jq9/qU46i6oyHwIAEdqz
	 oj18HI1ejjsYGjA6WBWW+TvJ2qfu+fM39hteCLyuGwAJ0dr9Q0OpLI9wHgDC3iz+JNZGV
	 KU8zf5FB1bGE5c1332lu7sMtQv4nuW8SgaISHPHfL0045zfh4f/9x2yM3ot8VJSBmVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429193;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=En4CJxqhYQpQCF9snJE6JODW855DueNqvlKyRQdojVU=;
	b=RCzkICCnwEg6HVtaqHAqYJ2AAcugd5tYMvV66CMTPeozxh8caqGajr8WLsV359Wv7Pc6
	 sjGLFVUFPX7NDWTGD5DPoQkrXbq98Zn20ce1NKmm6/HvknkOAoP5gLcJLx5Bll9DTVc2P
	 EU0gShrImn+FuRuS/qToagX33BKNNisNe10vVDE0L/flXUdmNJSu8zcUIt3sxWhUzzRO0
	 HjCiBnkYehEjABMcjHmRK0uFSF22xd62pwtVDfwFYN6WByEgIaMEj/NtfCWZZBSaF0U1T
	 KRdFFhcsEF1eEBATz9iZhxG62UxHC6mnEw2gY9Epb3CIoohro/FvWmEHBOw++lPfkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="HItqKh+/";
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE786606A339
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 13:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE786606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HItqKh+/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429191; x=1797688391;
	bh=En4CJxqhYQpQCF9snJE6JODW855DueNqvlKyRQdojVU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=HItqKh+/PVTEzY9i5O3dd1Z2WCd42wuE6E9CNkYkzZUgsHj6ux1BlWQ14o8PLZ5bN
	 /HhulWuJ48CwX28BpgGTY4qangV2tH1QEoimVlct//wiQzxfYRWfmjl+pCzhKzSJ09
	 FIwda9ptwGpkw7wN185wZAuR9GFAJ0ga55yLrVBzQ5rbHoTbmUOjxU7018uj/6MjkH
	 8wi+Z6zjT+QOjRKi7Bm6FSS+0oSVrfB5Y30OfERacaGwqKOQJJ9wDFAAEvRODth+3C
	 c6BZGEMRoyeyv66xymblj562HuZoZKJlRZWO0Oa7ruITeb4pa5qx+z6IqCf/oKBFw6
	 kND+GeLPC8aDw==
Date: Wed, 16 Dec 2026 13:53:04 +0000
To: Stephen Boyd <sboyd@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>, Kai Zhao <zhaokai1@hisilicon.com>, Tao Wang <kevin.wangtao@hisilicon.com>, Leo Yan <leo.yan@linux.dev>, Ruyi Wang <wangruyi@huawei.com>, Kaihua Zhong <zhongkaihua@huawei.com>
Subject: [PATCH] clk: hisilicon: Release the Hi3660 stub clock mailbox channel
Message-ID: <UYXNgzb_eVHtPrpHNW9-qQIuWT5GDw1P7RKkpmSPO46m-f5M0pZsTbNjNyXKkx9g2NiVmSZ8yRHahrLoTJbowQBPG4O3EEt5tUYSTnXyzvQ=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: e63aad7d77f52d0504c467b43c7cb64e665f84a9
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

hi3660_stub_clk_probe() requests a mailbox channel, but a later mapping,
clock registration, or provider registration failure leaves it allocated.
The channel also remains allocated when the device is removed.

Register a managed release action immediately after the request. Devres
then releases the provider and clocks before the mailbox channel.

An x86_64 QEMU KUnit test forced resource mapping to fail after the
channel request. The channel release count changed from zero to one.
Hi3660 hardware was not tested.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 4f16f7ff3bc0 ("clk: hisilicon: Add support for Hi3660 stub clocks")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/clk/hisilicon/clk-hi3660-stub.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/hisilicon/clk-hi3660-stub.c b/drivers/clk/hisilico=
n/clk-hi3660-stub.c
index d28118f4cfb84d29b9b8aee50892d776ea22ed24..abecafee5a81effa2344d355948=
4a24b3e9ba0eb 100644
--- a/drivers/clk/hisilicon/clk-hi3660-stub.c
+++ b/drivers/clk/hisilicon/clk-hi3660-stub.c
@@ -111,6 +111,11 @@ static struct clk_hw *hi3660_stub_clk_hw_get(struct of=
_phandle_args *clkspec,
 =09return &hi3660_stub_clks[idx].hw;
 }
=20
+static void hi3660_stub_clk_release_channel(void *data)
+{
+=09mbox_free_channel(data);
+}
+
 static int hi3660_stub_clk_probe(struct platform_device *pdev)
 {
 =09struct device *dev =3D &pdev->dev;
@@ -128,6 +133,11 @@ static int hi3660_stub_clk_probe(struct platform_devic=
e *pdev)
 =09if (IS_ERR(stub_clk_chan.mbox))
 =09=09return PTR_ERR(stub_clk_chan.mbox);
=20
+=09ret =3D devm_add_action_or_reset(dev, hi3660_stub_clk_release_channel,
+=09=09=09=09       stub_clk_chan.mbox);
+=09if (ret)
+=09=09return ret;
+
 =09freq_reg =3D devm_platform_ioremap_resource(pdev, 0);
 =09if (IS_ERR(freq_reg))
 =09=09return PTR_ERR(freq_reg);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


