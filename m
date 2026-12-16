Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428961;
	b=crfYRLpa42G1QvZqRkNpSeQA5S1v3cakdw/KMFCjwdsKha3B6tKY998HUsvasi+GHZTo
	 Tr8o290FHqWOu97uKO8QqBVqsoP+dPtEKpEuT8WpDzqiqkOVymDMHhAFIShX2fv8Vr6Ou
	 RN1MAFW3PWcEgbA4oYUPmWeszEmCKmIKyKx0PsQu7xCTNjaOBG1a4S+Qifp13rKCju0xB
	 SQTNi3vdKXC1IGMZZ/cFPx7bYOWEQZEUz1QxvzdmFhbZsve6QGxNzmdeJ+PHZq5Di42vH
	 s3Z03/xJqU4UOVaLfacz2V8vjzy86z0I9XhzNxWEmaqYMA/aJ6tfeFeQCvw6YSo/Ncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428961;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F5/ulbRLE3bew/90UvkwKMoCSnOkoiyMEsIooSpKjTs=;
	b=RDyFdBzNty5yKUqSTt4wevQwnUm8uHOODTjnyulUvWqXVZhn3fljrJnGi/XVKq42sZxf
	 NPTFvdeMrAdGos1iz1lpi/Aagt8Lg4BQgjTvW/yBF0SyujkhGEB6AQ3BTPheiywPWqock
	 6BIci7EYmEPdezyqvtdrixm9pLHbCZ01ZTK7U1XWeXjfRlb7CmLu+G8sEoy6H4EeFHlM4
	 pVj4vCwtdvgEdzj5weAEfvzk6JLah9u4yh/87Dq+QmSbaNiuKmovkvBgjbLZ3mQpBTsOa
	 HxrJwRMY8TR8fe384sZdwUQxvzuZ98uhTcrHSqFvlTj/6e5UuSlTA8AzLu9Squ/aawQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CtVGL0Ji;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F120B606A320
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 13:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F120B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CtVGL0Ji
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428957; x=1797688157;
	bh=F5/ulbRLE3bew/90UvkwKMoCSnOkoiyMEsIooSpKjTs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=CtVGL0Jic17OFnMxCtZLsomiqnSQfJGhKggOl8hFg5lspv98872D6quFjLq+w8Bth
	 cndL2b1d/jMF6WSSDcKnB28Q6DeSSFi8O4FCAecwxACdS6G0/bR1hfwzgcJ25zsXTx
	 Dkn+6z4lH4IuVI/4sLB/yEw/j8WrTuhmHJEoVb13H+jJnny9YvjK6eWOQZAoJim5sH
	 Y5/Kd5IokSoDY8Ji4ZY0u4Xqm8XoLPhir7Kg28jW+90ZUOELUydae0uKcia/pvbgS2
	 lDSdtBb8KYUtBRlTdcRLKNjSM6l8kljOJ0SLjYQvym0l6tSxHUcGjs6lJaJJqVWlXd
	 5/7EJeuYoarzw==
Date: Wed, 16 Dec 2026 13:49:14 +0000
To: Stephen Boyd <sboyd@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>, Leo Yan <leo.yan@linux.dev>
Subject: [PATCH] clk: hi6220: Release the stub clock mailbox channel
Message-ID: <ckqifgmM-u3dBKfHHnR0HS6A_GHV3ZukcvRTHk0cYaGvtv9pHp0tYX2fq0PrHzCyVSRd_fcPtGziSzw_AzzRR4csWGl5JPSYzCp0LCPO8Nc=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: a74b0bd2672d5672de577c23ac53a6919d022838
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

hi6220_stub_clk_probe() requests a mailbox channel but never releases
it. If clock registration or provider registration fails, the channel
retains a pointer to the devm-allocated client after probe unwinds.
The same channel also remains allocated when the device is removed.

Register a managed release action immediately after acquiring the
channel. Use managed clock and OF provider registration so the
provider disappears before the clock and mailbox channel on teardown.

An x86_64 QEMU KUnit test forced clock registration to fail after the
channel request. The channel release count changed from zero to one
after device cleanup.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: c1628a2c416d ("clk: Hi6220: add stub clock driver")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/clk/hisilicon/clk-hi6220-stub.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/hisilicon/clk-hi6220-stub.c b/drivers/clk/hisilico=
n/clk-hi6220-stub.c
index 5191f8bf8b9489c17a46940c582d81202400a9a1..0d371ee986c4c473ad40d916393=
be89abc95ab72 100644
--- a/drivers/clk/hisilicon/clk-hi6220-stub.c
+++ b/drivers/clk/hisilicon/clk-hi6220-stub.c
@@ -51,6 +51,11 @@ struct hi6220_stub_clk {
 =09struct mbox_chan *mbox;
 };
=20
+static void hi6220_stub_clk_mbox_release(void *data)
+{
+=09mbox_free_channel(data);
+}
+
 struct hi6220_mbox_msg {
 =09unsigned char type;
 =09unsigned char cmd;
@@ -197,7 +202,6 @@ static int hi6220_stub_clk_probe(struct platform_device=
 *pdev)
 =09struct device *dev =3D &pdev->dev;
 =09struct clk_init_data init =3D {};
 =09struct hi6220_stub_clk *stub_clk;
-=09struct clk *clk;
 =09struct device_node *np =3D pdev->dev.of_node;
 =09int ret;
=20
@@ -230,16 +234,22 @@ static int hi6220_stub_clk_probe(struct platform_devi=
ce *pdev)
 =09=09return PTR_ERR(stub_clk->mbox);
 =09}
=20
+=09ret =3D devm_add_action_or_reset(dev, hi6220_stub_clk_mbox_release,
+=09=09=09=09=09stub_clk->mbox);
+=09if (ret)
+=09=09return ret;
+
 =09init.name =3D "acpu0";
 =09init.ops =3D &hi6220_stub_clk_ops;
 =09init.num_parents =3D 0;
 =09init.flags =3D 0;
=20
-=09clk =3D devm_clk_register(dev, &stub_clk->hw);
-=09if (IS_ERR(clk))
-=09=09return PTR_ERR(clk);
+=09ret =3D devm_clk_hw_register(dev, &stub_clk->hw);
+=09if (ret)
+=09=09return ret;
=20
-=09ret =3D of_clk_add_provider(np, of_clk_src_simple_get, clk);
+=09ret =3D devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get,
+=09=09=09=09=09  &stub_clk->hw);
 =09if (ret) {
 =09=09dev_err(dev, "failed to register OF clock provider\n");
 =09=09return ret;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


