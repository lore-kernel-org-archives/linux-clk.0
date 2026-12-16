Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389643;
	b=RAFFTQFNCR5RMnOTvp0B/GvchorRAVpq7KBUn5EN1x1VlYgHTjYUBYwvPDH0vQWTaiQB
	 2jDnRxJaT4xEmPHxCjbLKxYMnlXta5gEY8fAGvh7ga4wzMSM39jvsgvMcfS4/mdb5SOF7
	 rG8wjzaWMflRzy2SmveEbYUA7rcfqFe1UMNPWfDOIzqZVV9Wix+dkFkRZko3igUOj4tFW
	 loDSvQpH2XuA0RuQgP6ugMc2flhYgyQA3FG6VB9mC2/HzZf5KFqfh0gh5IYq5+fyrVvb1
	 gRlsM0a3Py2jV5XxyUuug1TrBH2vsF6LocRBWjIclyKdKSHJlu6qroNaH67AFn9ZJTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZU/qa69o1N5j6dCgziipvDggAmj1e3UL4lt48eOwb+8=;
	b=3rrFJFPlmpp+McOjBUOhoIXoXe3VYgC1oOaDQuXCk9/aKyeuvJuF9J1m371WVrNOm2kb
	 KUssE7UMH1joUSR49Rk7G9gUWs1VUx3tLPdUg6l0iRRFqc9Mfae0GsCxXrQneDI7Nkziv
	 QgbjQD22J7l5ms6OQG9E5aG8Iv6AiVroNSOfHGkA8n5ufGYMd5TKyM0KruKPoSKIQFkdS
	 hYT/1RhiSxBl8fR3t/0MbAX+OoPbDcvaYu45sPOluXgruC6Ed6sDOmGZAnp/Ofivp3/0L
	 SoRiU9Ei86my5Xh8yMqsnCXt7pnNfRTXIZEKnCPMYdn6x26VFQ9aVQaeh137IWRsntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zt2Rv1J7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDAC606A31D;
	Wed, 16 Dec 2026 02:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zt2Rv1J7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E760F1F00936;
	Wed, 16 Dec 2026 02:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389643;
	bh=ZU/qa69o1N5j6dCgziipvDggAmj1e3UL4lt48eOwb+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zt2Rv1J7JzhufgPmXWL5oUIqi3ua5En0g23rmc+y6oQn5gKJRLz03DVDQEwbv+7yX
	 P3Nt1PzkQK9RXl2Tle76FtRIFV5x2J1ydhNn2BS/LUjVKqnHU5QgWNOdBhA6oPIOhr
	 elKsHl0uK7vHOB4vMtwihCzfFdHn6pa3Ci26TKILmDJv8WesbqEF/BYtK36P5dzVrU
	 SPeu0nY7zKaxIVi28jSJaajvq5BeIGHE+BsAFGssJwfuit+kRKzey5m157P0MRp/e7
	 NKktEl/G8lgaMmAf6XAHvh6gZ4ks+ivG5wqscxRSFXS+YredtVDWMb+tLry9IEJqws
	 VPcLRlsJ29CKQ==
Message-ID: <sashiko-outbox-271915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 4/9] clk: realtek: Add support for gate clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216024639.3411373-5-eleanor.lin@realtek.com>
References: <20261216024639.3411373-1-eleanor.lin@realtek.com>
 <20261216024639.3411373-5-eleanor.lin@realtek.com>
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
Date: Wed, 16 Dec 2026 02:54:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: realtek: commit message names clk_regmap_gate_ops instead
  of rtk_clk_regmap_gate_ops
--

commit d3f9269cd8d502aabdfa9e629468214f051a4efd
Author: Cheng-Yu Lee <cylee12@realtek.com>

clk: realtek: Add support for gate clock

This commit adds regmap-based gate clock support for Realtek clock drivers,
including optional write-enable bit handling.

> Introduce clk_regmap_gate_ops supporting enable, disable, and is_enabled

[Severity: Low]
Should this say rtk_clk_regmap_gate_ops instead of clk_regmap_gate_ops?
The patch defines and exports rtk_clk_regmap_gate_ops in
drivers/clk/realtek/clk-regmap-gate.c, while clk_regmap_gate_ops is an
unrelated existing symbol in drivers/clk/meson/clk-regmap.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216024639.3411=
373-1-eleanor.lin@realtek.com?part=3D4
