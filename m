Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841545;
	b=RMI0t4801C03yRDTvtAVdI1wuyDecLmz1VDBWQCiVkSH2k0d5jwsqCWkD2F6f/wS/Qba
	 A36/P76yXgGMcWaWRvZnOdz//vbP9ybmYAlG2I0xnIq1VPoi2LHGwooLXXZNUJYi+30Yy
	 2CGP3tJZ0mXpdj+MtkXO9AQTHL8NwXyLhyNvL+GCLCSz7vD4c/6AsMZgJrZ2xfGgDMLAi
	 ZNnsQnnaQqlkKEcRZIJ46ZaKyBWpuJYRHpfg77I0elE7mfTFwkgoRUcAS47Mtibcn8+bf
	 2ezVQCrd8vjPsQJj1T8y0hswjEY2+DUcAKylyB9e8UYEUiTocgRzsoSxydFL77UkYPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841545;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=TJjdPMNlDBls7MG7PeJ18wjY3p/AtqTzboNacaK+JJs=;
	b=IXPdMWe00B4rKWTzyi/ZSpEAsp+ct5S9uf7pyCVf1lv/fXnQNXKdMdph4105XN8VTE5V
	 5DLIlj36onBONIOaIiOZ38M+FWMERnjjFLiWDRGoCxNGblVGmX3nx19+TjrXrcDystwoT
	 BrpU/riCbRpibzhMj0cSW1lPPuZt03FbEzYFVxfbLFKc00M8c4U4FVOJGs8o6Bklt0WJu
	 STiYf2yBs/r/2eJyiu5Dlwt40eijfMm9XFpYpck8G49W4v+O7L9NIuuAWKNNbhUpO6l9k
	 qroUoVkpu8SHCAp1v5HAeR1n0PsHfAbG/BMHo9Ukf7swH12hIZb7HNoW9Drs+tn2BBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=oCIvZEUZ;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBE8606A31A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=oCIvZEUZ
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261221082535epoutp03c084db43dc67816d4767c2a46326e0b3~zN1nz-nc60994809948epoutp03W
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:25:35 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261221082535epoutp03c084db43dc67816d4767c2a46326e0b3~zN1nz-nc60994809948epoutp03W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797841535;
	bh=TJjdPMNlDBls7MG7PeJ18wjY3p/AtqTzboNacaK+JJs=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=oCIvZEUZIrUmUVylOwND2UQu2Qs9FInBiXc3B774ozNQ8cFV+tzfDcIrhHJccould
	 UcoqHgrweD5zbco8eb2TCTJg6zkkMDd4MtleaxXzXJpEd/fS0pettaC9pk3CEo4aPJ
	 z7WVg+PW7jUEeVdaWDTW6zU9506MF4DA0zMYu5co=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261221082535epcas5p25c05a62db7ad4bbba098f1e2a52b2b8b~zN1nVHex61845318453epcas5p2H;
	Mon, 21 Dec 2026 08:25:35 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.94]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jtBCf3LpSz3hhT7; Mon, 21 Dec
	2026 08:25:34 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261221082533epcas5p208abaa975d9efaa5c66908bd6219a81f~zN1mC6cEf1191011910epcas5p2y;
	Mon, 21 Dec 2026 08:25:33 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221082531epsmtip2e3fb0b5379f914b9a765c3d83bfe9a14~zN1jsV2Mx1331113311epsmtip2X;
	Mon, 21 Dec 2026 08:25:31 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Raghav Sharma'" <raghav.s@samsung.com>, <krzk@kernel.org>,
	<s.nawrocki@samsung.com>, <cw00.choi@samsung.com>,
	<peter.griffin@linaro.org>, <sboyd@kernel.org>, <bmasney+clk@redhat.com>,
	<jbrunet+clk@baylibre.com>, <robh@kernel.org>, <conor+dt@kernel.org>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <is.gandhi@samsung.com>,
	<ts.amit@samsung.com>, <pokala.reddy@samsung.com>
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
Subject: RE: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
Date: Mon, 21 Dec 2026 13:55:29 +0530
Message-ID: <000501dd9124$d8e688a0$8ab399e0$@samsung.com>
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
Thread-Index: AQKE52TNYXyw8X5JwYsW7/R6fUbq5gL+b42gtgCFvMA=
Content-Language: en-us
X-CMS-MailID: 20261221082533epcas5p208abaa975d9efaa5c66908bd6219a81f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
References: <CGME20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc@epcas5p1.samsung.com>
	<20261210065023.3056582-1-raghav.s@samsung.com>

Hi Krzysztof , Peter=20


> -----Original Message-----
> From: Raghav Sharma <raghav.s=40samsung.com>
> Sent: Thursday, December 10, 2026 12:20 PM
> To: krzk=40kernel.org; s.nawrocki=40samsung.com; cw00.choi=40samsung.com;
> peter.griffin=40linaro.org; alim.akhtar=40samsung.com; sboyd=40kernel.org=
;
> bmasney+clk=40redhat.com; jbrunet+clk=40baylibre.com; robh=40kernel.org;
> conor+dt=40kernel.org; raghav.s=40samsung.com
> Cc: linux-samsung-soc=40vger.kernel.org; linux-clk=40vger.kernel.org;
> devicetree=40vger.kernel.org; linux-arm-kernel=40lists.infradead.org; lin=
ux-
> kernel=40vger.kernel.org; is.gandhi=40samsung.com; ts.amit=40samsung.com;
> pokala.reddy=40samsung.com
> Subject: =5BPATCH v5 00/14=5D Add clock support for Exynos8855 SoC
>=20
> This patch series adds clock support for below blocks found in Exynos8855
> SoC TOP & PERIC PERIS HSI USB There are many other blocks, for which the
> support will be added in a forthcoming patch series.
> Signed-off-by: Raghav Sharma <raghav.s=40samsung.com>
> ---
> Changes in v5:
> - Addressed Peter comments about name mangling
> - Addressed Sashiko review comments
> - collected Rb tag on patch-5
> Changes in V4:
> - Addressed Peter Griffin comments about adding QCH clocks etc
> - splited CMU_PERIC to a seperate patch
> - collected Reviewed-by tags
> - no change in dt-binding, only .h in include/dt-binding is
>   updated with new clock defination, so kept all earlier Rb tags Chanegs =
in v3:
>  - Addressed Sashiko review comments
>  - Collected Reviewed-by tags
>  - In patch=232, added samsung,sysreg property to the binding,
>    somehow this was not cought by dt_binding_check
>    Have kept reviewed-by of Krzysztof on this patch Changes in v2:
> - Removed name duplicates login, as pointed by Krzysztof Kozlowski -
> Corrected the sequence of binding, driver and DT entries
> - Removed <linux/mod_devicetable.h>, as pointed by Uwe
> - Added all the TOP clocks in single patch
> - Organised the patches in the order: dt-bindings =E2=86=92=20clk-driver=
=20=E2=86=92=20dtsi=0D=0A>=20-=20Added=20Automatic=20Clock=20Gating,=20as=
=20suggested=20by=20Peter=20Griffin=20-Since=20we=20are=0D=0A>=20adding=20A=
CG,=20we=20need=20to=20add=20SYSREG,=20hence,=20added=20that=0D=0A>=20-=20F=
ollowed=20the=20name=20mangling=20strategy=20as=20mentioned=20in=20clk-gs10=
1=0D=0A>=20=0D=0A>=20link=20to=20v4:=20https://lore.kernel.org/all/20261203=
151046.1562399-1-=0D=0A>=20raghav.s=40samsung.com/=0D=0A>=20Link=20to=20v3:=
=20https://lore.kernel.org/all/20261113110612.3265841-1-=0D=0A>=20raghav.s=
=40samsung.com/=0D=0A>=20Link=20to=20v2:=20https://lore.kernel.org/all/2026=
1009120137.2801911-1-=0D=0A>=20raghav.s=40samsung.com/=0D=0A>=20Link=20to=
=20v1:=20https://lore.kernel.org/all/20260728121111.2077860-1-=0D=0A>=20rag=
hav.s=40samsung.com/=0D=0A>=20=0D=0ACan=20you=20please=20take=20a=20look=20=
at=20v5?=0D=0A=0D=0ADo=20let=20us=20know=20if=20you=20have=20further=20revi=
ew=20comments=20on=20this=20series.=0D=0A=0D=0A
