Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591671;
	b=Qpk5/4QKQj9mHIAmoTY6Sr3btUh4uz0npU0yNhzspraWB+/Pbk5t7vuB96wEYz1/lM5n
	 h5eH2A7wIe+Gr3Gx5fAAyFjprvwa3IE8oU4KuDK5zd7jCyg+rzRKzYfIIX7+jYIl1gWc/
	 Iu/SeAsFx04UaXhPZIGkl+HbyUiMtd8j3qbQiDYf1WBndbH7uvatuD3bc1t4JbQJwaLAV
	 D7v83/7VKPr2ik0jsqyOBI4kL527rGBUspzenq5+xLRqWRQ3+t2oBZOAM4NG9l0Ns6X2E
	 iNKfI/xiWDWcFw46lRRaMkv1QHO4nLdK2r8X+90J+eUuWBt59LMJ6elC5GjfLUk2htw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=79c0aGJwZ5uvEDRP39D5jIl9welK3n8P+gS21RydAuk=;
	b=RPW4+uWFEPa28OkCcBZ2v1uMsQo8R8ZUYD5jBCPgCzU7SjA7kVrVkOSC2ix/PDMrva0A
	 nsSxHbar/INx8FAaP5Huu2FW/Vkp34V1Iv7i6IZ+TFI8B96eG6EPjgmHf5dAaAifx2yWS
	 HmiaMTwr0Av6YLLlOLZaBOSNbJKKK05ESoCv6b1QKDTrWOXcO8w7X6N/27x5Fz7g2xLTK
	 xwjlgcJg5BlcsKUFyn3sgOtCsvP6IYvOSsteatazc9/EusRqq68z2MFXm7ppxtfksfUuU
	 YcGj2SfZ+KIkH/L48amCNLZljdXq28IQVYkBn8tu+BY59vT5gpV0f6EamxgBkuodB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggYFx+W5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7667606A32D;
	Fri, 18 Dec 2026 11:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggYFx+W5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8291F000D9;
	Fri, 18 Dec 2026 11:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591671;
	bh=79c0aGJwZ5uvEDRP39D5jIl9welK3n8P+gS21RydAuk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ggYFx+W5gV3DsfZEDcrchNUb0HbhGitpKI2ukUNa4Iw0kIyK+Cbn1g0A2/r1g5jgF
	 69lIPG9CFrA1MTtJO9NA9HuOviC9d272Pb6G8/9bZkYNCNojVxagj5DWOGLHWXHnaJ
	 Ogcipl0tNx8Tg+k+Fm97xQYkysQXV7qgr3MXbeNJeMjNEnBG41bi/zhS+rSasfs23A
	 DR10I5pVsPe83NoT24WUpIBg2DxLvO0yVhYgRV9GiVYhwJX6FV+6QrIRm7jbu8nq39
	 h/ccu2nmmptEzQelAXUkCSrEuu1yXNZ6MwBe/GAvU2nJTwLVtNO/XVZT9zBfEc/qs/
	 KrggGSh1/4idg==
Message-ID: <sashiko-outbox-277399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/8] clk: qcom: camcc-nord: Add MMNoC voting for camera
 titan top GDSC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-4-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
 <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-4-b4865dc93199@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:01:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: camcc-nord: missing Fixes trailer on bug-fix commit
--

commit ce69f0b70effb75530c1f3a9f2406200451e979a
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

> clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
>
> If MMNoC collapses while the camera titan top GDSC is still enabled,
> MMNoC can get stuck, causing subsequent bandwidth requests also to
> fail. Fix this by explicitly voting for MMNoC bandwidth while the
> camera titan top GDSC is enabled.
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for cam_cc_titan_top_gdsc.  Should this
include:

  Fixes: 9d949214ad2e ("clk: qcom: camcc: Add support for camera clock cont=
roller for Nord")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-camcc-tita=
n-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com?part=3D4
