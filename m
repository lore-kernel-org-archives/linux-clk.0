Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850206;
	b=JErdxc4biWSIHJS2h81KK/Kv8OUH5HD42EYVZiVHsUayHEQ8Vb6VYQUbyJKQlQSo7iJs
	 iuKSpoh0OnxShHq5c/cpiSeGWSX1zM7fbQdLp5N90PbBfj0ME27TXc+URGXJp4BiRxqZC
	 C8xwJLHYby5tQLfWg7JePoPn2vWSErTtSxJg9AYJ5zetYnwvC3vEaNr5fU+c0jzfC5VmJ
	 tVE9Wo8J385o/XZuCGnsZT/387LPWbnqdJCkSUjmLw3mU9N7OzvQGQ22kONb2QIfvNetC
	 bWHBjAhxQ0ccURMm/Vkm11HE4BYBbTFIc7U+ABuadlnB4XknjkHnciKpuSx/61h13bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850206;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=kFw6aEHfnOSA4u+1MTdfwA0M0fCkJDf7Pc+zm56kA/M=;
	b=JKgf5drbgbmbl7gWefdFxskKsjZNYpmZbB4pQsvm9SBtu0bjLxuFGI0f7ChDP7/vuUkt
	 CryFd6OIbDlNeM1HGPjHBJRNuSy50EAri3OSbalygp6URPtYmSo1fXInaedXCCvvl3jDB
	 X2gNVAtYMmOK/SWNFsKkyexgBBjvPt3oAuorehedA2otBP1uj5TV3hNSIcz5rz43NxmSy
	 S2CfOKyMgNOIdYejMophom65KC/ol8yohE/aFnBOJudFCRHb2zZc8hCZxf1/yGmdq+WEC
	 qNPCpcgg6euSwFrus+0tf6KkEUUlYYbMVsgtxCSF2sqeCozTgY08KGjzB3e6tlSIuZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uSwdlRfV;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5114D606A33D
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5114D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uSwdlRfV
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp03d7a806a6e38a3595c2fdd7ff2294ce88~zPzwTDKmj1917119171epoutp03V
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261221105003epoutp03d7a806a6e38a3595c2fdd7ff2294ce88~zPzwTDKmj1917119171epoutp03V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=kFw6aEHfnOSA4u+1MTdfwA0M0fCkJDf7Pc+zm56kA/M=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=uSwdlRfVSG432Ca8kmyNkZOZ4qSRCCeISXR+cCaKciq1ssPXFZ7sDkwAOlWduw1Be
	 bkSywD4xO/hzpfpLI7WBSuP0dQ2S1xYSKLvGYbZNPueyMLgFjykz7u3hbM3l5Ey/E+
	 zDYVwpEyOqoDVX3oG9hT1ej+r9+fAz/5qpVQT590=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261221105002epcas5p37654213827e3e313214dbf2e701a2c07~zPzvxEBhM0627206272epcas5p3H;
	Mon, 21 Dec 2026 10:50:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jtFQL5sQ3z2SSKY; Mon, 21 Dec
	2026 10:50:02 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261221091543epcas5p3fc6f1a4488a6efa9ff3eef20b7f3dfa1~zOhYwl2oj2492324923epcas5p3b;
	Mon, 21 Dec 2026 09:15:43 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221091540epsmtip2f48ddf23ced67bd259f25345397db61c~zOhWinz-W0917409174epsmtip2S;
	Mon, 21 Dec 2026 09:15:40 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Krzysztof Kozlowski'" <krzysztof.kozlowski@oss.qualcomm.com>,
	"'Krzysztof Kozlowski'" <krzk@kernel.org>, "'Sylwester Nawrocki'"
	<s.nawrocki@samsung.com>, "'Chanwoo Choi'" <cw00.choi@samsung.com>, "'Peter
 Griffin'" <peter.griffin@linaro.org>, "'Stephen Boyd'" <sboyd@kernel.org>,
	"'Brian Masney'" <bmasney+clk@redhat.com>, "'Jerome Brunet'"
	<jbrunet+clk@baylibre.com>, "'Rob Herring'" <robh@kernel.org>, "'Conor
 Dooley'" <conor+dt@kernel.org>, "'Sam Protsenko'" <joe.skb7@gmail.com>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-3-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with
 number of clocks
Date: Mon, 21 Dec 2026 14:45:39 +0530
Message-ID: <102065302.41797850202818.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAG2ethNAmkcTNi2UStDoA==
Content-Language: en-us
X-CMS-MailID: 20261221091543epcas5p3fc6f1a4488a6efa9ff3eef20b7f3dfa1
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083600epcas5p34fb4c9161176411a6ea55c881882794c
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083600epcas5p34fb4c9161176411a6ea55c881882794c@epcas5p3.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-3-daab0fa130a0@oss.qualcomm.com>



> -----Original Message-----
> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Sent: Monday, December 21, 2026 2:06 PM
> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
> Masney <bmasney+clk@redhat.com>; Jerome Brunet
> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor
> Dooley <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-
> arm-kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof
> Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Subject: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with
> number of clocks
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks
> should not be in the bindings, as that prevents changing them.
> Remove it entirely from the bindings, once Linux drivers stopped using th=
em.
>=20
> Signed-off-by: Krzysztof Kozlowski
> <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  include/dt-bindings/clock/exynos7-clk.h            | 12 +-----------
>  include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -------

Probably two patches, I know exynos7 is common, but still two different SoC=
s.
Two patches will also ensure that during bisect only one SoC change is effe=
ctive.=20



