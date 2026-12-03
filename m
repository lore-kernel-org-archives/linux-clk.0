Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335521;
	b=HwdLRakuADAn1ar4R4MvliykeNFdXBOvAL22uwiVsBnzqm4jDIWr+5P4VJ6reWrFFAnQ
	 KQGw5qUesM9/2ZUS/JFL+xsWoOMwa4V8tybymv9VDozodB38tZNrhxf1asB6FavDG4ZNA
	 sEALeBfov3sxkGXdW1kLzVVl24goDN7USdzI6sQsHfzfRTc+UB85zzy3j8bR1ZILkbIgu
	 XZXFF+WkEONoKInprQlqNcjw7MxiKsZiSUQUlmshV62JuY+zFUOocBWXS+1ilL4nXTGhP
	 GQYgLR7KzZ5ci+KmKIWwEXlOEHhNcUncQu7pW5lf/iSbM7FCl1rNnqs9aNpEQijCQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pU7x+SGlu0EturhjhZZsCzyak5ui7FcJhiKMxV135j4=;
	b=00DFYGORy7PxyN6I2JV7gjtLLA0q6vc3pHoZvww/BNWy4cHfI3wlyCfgjU3dLTAumSFM
	 bsgAnijmeEbc76TlVSR0c+/1itoNBT9PAmaVFkFFZfVbZNbEnMUAvkmzABIPMJfvhzVsQ
	 Hgzv4HPdF4TReog471TLzAuVCWtnn24/w6uwau8qGxGQwZowt1OtNrcCV3S1evKQEomra
	 bxQbkJL/SJpGNX3vP1NNQurzK5Mdf827oAjoVJ0p4Cs6vakH8sSz4TKWiW7apbsPX/S2k
	 UYlr5UGQKFAV3LApwYb8lxvgn6OsTbekPKvlcaovwAqZlSju3ndJECdIVHVta+Q+GiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsY8ow0y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB2C606A330
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 22:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsY8ow0y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31541F000C2;
	Thu,  3 Dec 2026 22:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335521;
	bh=pU7x+SGlu0EturhjhZZsCzyak5ui7FcJhiKMxV135j4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hsY8ow0y3Sf0lrVTovh1nuXlUt091xEk6k7WDdqHlBo50WrGRTLsumKdwHnLQYnhz
	 RkKp2We3KvLcVAysC2CETDq5fPs4isQGbO821WVxbk1gNadVswQWFC+ZanYNB2Kwz0
	 VSQXyANxBB+tuZnj1/jg1F5SSNys5Bk3ozyeSZYIK475mrDbQwAtlmdsy/zIiRvgXR
	 mx5Dky9NdYIqDomCbGunjX64iKRL81y9/lNDr4qH+7hKPj8RuJBEyyZcPOKDsgWw2r
	 JO7kC8K21aRScap8Q3UDAGLnGcVX5lpT/7wkzpk78vCplg6Vxn8tyIJk1PJIP/uvHP
	 eNutqt/v7BZeQ==
Message-ID: <sashiko-outbox-248728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Register set_hwmode_dev callback
 for USB GDSCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
References: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:05:20 +0000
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
- [Low] clk: qcom: commit subject names gcc-shikra instead of negcc-nord
--

commit 905888cae9b3810e1423574212e86f72fab0799e
Author: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB GDSCs

This commit sets gdsc_set_hw_stay_on as the set_hwmode_dev callback for five
USB GDSCs in drivers/clk/qcom/negcc-nord.c so USB consumer drivers can keep
the GDSCs on in host mode.

> clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB GDSCs

[Severity: Low]
Should the subject prefix be clk: qcom: negcc-nord: instead of gcc-shikra?

This patch only modifies drivers/clk/qcom/negcc-nord.c, while
drivers/clk/qcom/gcc-shikra.c is a separate driver with its own USB GDSCs
that remains untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nord-usb-g=
dscs-v1-1-254a035965fe@oss.qualcomm.com?part=3D1
