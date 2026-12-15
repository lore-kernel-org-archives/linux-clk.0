Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342223;
	b=ehMF5U73Vuvck4rqYRh2A927Ewyi+9LOMOrP8NuURNyIwQXv4jDxkGuBlY2XeGXlBhlX
	 9drv6sJecZUn23T5EMd5BEZfqeDabQ44sOEJNV2t/h1rdRElTtjanMETJ5Mp9aJTE9m58
	 daBTSOiyg4dNsJdZ+CFPtVzXZkGH6bLLRdgp3uVmdk1g2pu+xNm/guAsFVWwdCdH+JCtN
	 i4hOhLLAcYf2uSYwwjUpAR5UEf9BkE/iqqwt0q8sh9PcKB+uIa2sub7W7jJnsM6LkIxO0
	 XBImPtkkD+M8FaVLZ4rcFe49vA40pCwEl9nLSLXUHOK7Ug7oUjvpRLg7fOH4wFNXPlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cG5Ew0MKgCZQOA6bcq0NqrTovgDvTtIWO20ej6qqCy4=;
	b=uUR0Hya91F95szt+/MOf8CQ0hofWMxlmHj1RbM1JLugKawcWlLu30+/7tLW01vZuyniC
	 VpzQC1a0jazwDi4X0QgWE2xXsMOl5XIrsGqKowf62Zvhq9SbYPDgGD3sgq0pYYIpMmtJv
	 Lt6w2L+PmJ5NgnKZA5JM01nH35NufEqn9/00skBf747xiOErk+B+vVjqAf8xFGVWLvYme
	 CJ6TTSkGQS/uOBbHMrkHJNo+s053+zMbCKX8jY6lUuM7LeZyWbnTNlR6zBuaRRwJahdmp
	 EKEVRAmPEenbZePDpmnuEi45VHU5VJekAQxAHBgop7nWY9lFYryeKx8zaK+d3lb+bew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibinyxFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44235606A31F;
	Tue, 15 Dec 2026 13:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibinyxFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A441F01568;
	Tue, 15 Dec 2026 13:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342223;
	bh=cG5Ew0MKgCZQOA6bcq0NqrTovgDvTtIWO20ej6qqCy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ibinyxFQQrY0MCDVkcuadw3Ofdv11HdAxm4zEp/nkIe+AL7jdKFUfxFsxYfv0v8J3
	 HqbmN2OmOPzkUJp+os5GlDrjs1PBPzfce9987NzjxGI5ZabRX1NUa++N9VboMDg+cW
	 8k0UAZ9MMlOB+WBt/9rX6xHm1mf5wLdpB79Eu2Hev1FXqSKBl1d6J067/a5isWEXD4
	 9Eul483PKpbhuWH1Mj0uQ7yod6ZHny6zq3vjBhO0CusZ1V2IiV8lgRARjzSu1ujBYu
	 v1RPAU5nIyrZ0SggO8Ti+ZK7DsGt/SUdFiXGMUFTeng20xVxMIfqSxaMxpWHABtgjg
	 D5eukmbVpNGgQ==
Message-ID: <sashiko-outbox-270704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:43:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/a6xx: missing Fixes trailer for DL_FLAG_STATELESS bug
  fix
--

commit 248dcc4ac46ed1568cf8c9be57d2c16e7acb8b5d
Author: Akhil P Oommen <akhilpo@oss.qualcomm.com>

> drm/msm/a6xx: Rename "gmu_mx" power domain to "mxg"
>
> DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
> to "mxg". Follow the same on the driver side and also update related
> variables to match it.
>
> While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.
> Otherwise, device_link_add() creates a managed link and the
> device_link_del() in the clean up path of a6xx_gmu_pdev_bind() triggers
> an "Unable to drop a managed device link reference" warning.
>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

[Severity: Low]
Since this fixes the missing DL_FLAG_STATELESS warning in
a6xx_gmu_pdev_bind(), should it include:

  Fixes: b0e029f7cf87 ("drm/msm/a8xx: Add Adreno 850 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D6
