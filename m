Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412178;
	b=UeS/fpXS/+Oga3F8Yyo2Pgsl1//mzbZr6I58I7/VhDBlTsSnTLQRQ4Kf02BZtQhLTw0i
	 eq51hFwLQYGUnWJGMBQ6em0Uo18ws+0ZukR0EAy5TtgbZekKla+w0dBiNgF1yI0oC/cEG
	 HU5bZW3CeMgwLpDfoLXC35yeY0r6VLO2HuXOfIBL+WmdgY1fgJGqtk5v33wZQn1DgVtgX
	 gLeOC+c0KppXGbjkLyJRucLd/zEq/TnEhs7tiX59MLArRzrVDVEDvSoolninRkxnodZx8
	 wLJxV3HCQZg8huXYzrt580fqTRi7hQ+SsUp8VAwoUhe2rL6/JnPhS7bYs+/qIeui7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VE5HPKOjzOlKf5vNc2ai1bsxHx9LAR+lG5HU49aFhSA=;
	b=Bzq8nLOWXsjPZoWmCqJmCCwaYP+mFyWECm+gWQZ0pQ5tD9bQSL2sg76olENtPOR/PAzw
	 JvubojNqlqwR89/LyrcCZHiUE0EMWlgRTuNZ6+O13FDLIVZdAfxGoZcvrSEL+jpe1v4gc
	 C8bvapXkjcaVgSBZVuTZNr+xSfWGT0Us1bGZIfcz5HkhEfzj3wd6GDywEQbyr6XxCMVPB
	 kAjMouaWPjR+xDQ5xNKUup2TnJ0YIAvCv1tTEwoMzlNhIaUbVZ4rtaevKRUO0yHe3zZ7d
	 xmNppS/u84cjd2CXQBjjIh7rDUDSSHanijEfbyt//LzHZi02IJM3DM3t6fkB8JHjYsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiFRuiA0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D72606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 19:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiFRuiA0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36FAA1F00936;
	Fri,  4 Dec 2026 19:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796412178;
	bh=VE5HPKOjzOlKf5vNc2ai1bsxHx9LAR+lG5HU49aFhSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KiFRuiA0UIxLY7iF4FA7+i0+0wcwGO491txEuA0Fq/SyzlNsUWqbV2zcwrvSeMKAi
	 yg/xcOBKJffrLHsKem7rhk82orggP3ubcDQKqqrmJER4j+LhX1yV98J7xfl76fBxGZ
	 P0MHgYSNK1eL4KK0qTJSwxJaC00xc1yZN/8quDP+fcp2Zs1kAAw56XRam7M6V9R8BJ
	 q7iXq+HPoMSIhxWWJ8MF2bBOlyApm0ydKnyb25xeNHG99CKWzaCQykmORxPRcSEkoy
	 someBMJW8N3hCNYIOiUDz7GTVNVMwphlDGu8vTbdyFQ0HaerdhDgzy+pXNZr2MG/D3
	 DxwjX8AxFjqFA==
Message-ID: <sashiko-outbox-250532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261205-nord-usb-gdscs-v2-1-a7902fa88247@oss.qualcomm.com>
References: <20261205-nord-usb-gdscs-v2-1-a7902fa88247@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 19:22:55 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: qcom: negcc-nord build fails on undeclared
  gdsc_set_hw_stay_on
--

commit 8b0e5b62a8bff4c0548c4f7bb1c32c4724fbe988
Author: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

clk: qcom: negcc-nord: Register set_hwmode_dev callback for USB GDSCs

This commit registers gdsc_set_hw_stay_on as the set_hwmode_dev callback
for the five USB GDSCs in the Nord NEGCC driver.

> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
> index 68ce4d6278baa..8f6a8cc8edc71 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1706,6 +1706,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc =3D {
>  	.clk_dis_wait_val =3D 0xf,
>  	.pd =3D {
>  		.name =3D "ne_gcc_usb20_prim_gdsc",
> +		.set_hwmode_dev =3D gdsc_set_hw_stay_on,
>  	},
>  	.pwrsts =3D PWRSTS_OFF_ON,
>  	.flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

[Severity: High]
Does this break compilation of drivers/clk/qcom/negcc-nord.c?

gdsc_set_hw_stay_on is neither declared in drivers/clk/qcom/gdsc.h nor
defined anywhere in the tree, so assigning it to all five USB GDSCs here
fails the build whenever CONFIG_CLK_NORD_GCC is enabled (the default on
ARCH_QCOM and under COMPILE_TEST).

The prerequisite series referenced in the patch notes that introduces
gdsc_set_hw_stay_on does not appear to be in the base tree yet.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-nord-usb-g=
dscs-v2-1-a7902fa88247@oss.qualcomm.com?part=3D1
