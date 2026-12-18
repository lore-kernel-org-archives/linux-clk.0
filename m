Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591623;
	b=GGfLjExh9mkRSGu9wRgkQCWiDJf8//JzSB5xdNOsSrR7oCpOg/L4+kYRkewVpfqx6kEJ
	 SpG0e/B71XbtNxn2L9RYGwOAclKW6BncDz0Ww6qjTOmXs5rQqsLDFz3YRMbtFA82ghPql
	 RV+fLQc/QuDwWwFo2KB03p1yAj2AyRBktZ9V8j3huq4HuxTsDv2Ivy2JA7059sBRS1P7R
	 EXLWolPya/M5DxeBLb8dOxKSXRK4IfWM2Ido39Gd+SohUehjUdJCfNeK6XtGhccHp+j6B
	 j7Q/8pzY26W8Ju3ZFKWBj2pj5s+dvUjqx85nZ6RBaOcgzocWbLiFx7CI0feFm2ll7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S6RrCn0pSFcUHMUQsBMS+LXyFeCdjrmRvQM2mCHkC18=;
	b=JNTDjg3VImkQp8bT5R/Zo7zyKiAdxZeWkS46Ie6/SCh5mIL3dqJQYsdLlxakc+Ta062G
	 NUVtQWs1GNlRnPmpnL5urDW9Ch8tUTxxj3d27ALEE1fZEJdkbdD4EKoahKpQsdQvLHQSN
	 t3NEDf7hBeNpsqyz42cpub1A0tQ4VHv2uh6JVcRnx/mcCitTnArhe2nHiKouvQXaprTVr
	 /1tfcFX/yulhKrlFJgIX+FOajkTXhhoXib+E90xIJSBGcYCD3X9dei+Y1p6woGapREdSk
	 5qRuatS3VgGklWh6daBGPHSnTJDiiijhulXInZ/9Q2XtX8SIvibgPeghuomI66S86iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZwR0uyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F70606A32D;
	Fri, 18 Dec 2026 11:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZwR0uyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4391F000D9;
	Fri, 18 Dec 2026 11:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591622;
	bh=S6RrCn0pSFcUHMUQsBMS+LXyFeCdjrmRvQM2mCHkC18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hZwR0uyHoCUrET3czeIC1+14Y2NLVu+kHo4kfxXtx77V4z1CY1+lWf8u3TcKvGxyC
	 d9RZUheGxjUoC5GnIl6tpnOAZvtglPRsQbJawDP5NM47s3FhnnoEZWQS+qxO9gkzbW
	 dBeKmJCA0f/ZumFgVR3HDaasqqmaClN4ktFKHoItm1Bo/3mftbfWl2K+dP1WdaEj/V
	 gD08xDD7ruGmXR7xQ4rpNQGp7TcovNnU0gfuX3/Uxk6qKRUYjUf4ed3VyNF7KUMKE/
	 U6OY8PYNJxKbiXTOvD20wX4oPD2QN4WedepSFYA6a/YM73rdCyKP5iBh1Ed1hqzQIT
	 SmoYr/nuYSF7Q==
Message-ID: <sashiko-outbox-277389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] clk: qcom: camcc-sm8550: Add MMNoC voting for
 camera titan top GDSC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-2-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
 <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-2-b4865dc93199@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:00:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: camcc-sm8550: missing Fixes trailer on MMNoC hang fix
--

commit 3c17c45d5473185b74f44935dd07b79e12ffc2ea
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

> clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDSC
>
> If MMNoC collapses while the camera titan top GDSC is still enabled,
> MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
> Fix this by explicitly voting for MMNoC bandwidth while the camera titan
> top GDSC is enabled.
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for an MMNoC hang when cam_cc_titan_top_gdsc is
enabled.  Should this include a Fixes tag so stable trees and regression
tracking can pick it up?

  Fixes: ccc4e6a061a2 ("clk: qcom: camcc-sm8550: Add camera clock controlle=
r driver for SM8550")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-camcc-tita=
n-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com?part=3D2
