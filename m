Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861327;
	b=iZJ/jAkMu9dwQdRxAoxYSlAF87tfVeVINhmkrZfNi/W5XMQQI2T6L1jSAObNyGAh9Te7
	 VcwvbPsfSfm0jcxDTt5F+q2ZyGLWmQpaSGZx1F9wKA24xEOTecK9Vm93wRrNhOyZTPrHz
	 +58zhgN4C8SHmSyPNo1g+ZtR0EUx4qa+1JVMucBvzU4E/6iJphV3RgpRz/VOAHSid/ljJ
	 1FkPzclA+50TCEqr9e8NNFiFBL6t1R8qyus64M8PzCnTIjFa2s+0oPeh8ZXb6IaktfxAM
	 wSNDt2slTLEtKE6ZD+fipQ4uPsFcSpJ5rQmW2+bW1Ee/ZMmRc0a1rhU9iUFGTOZEVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=igOPQyOQp8p9gALdG8tXuaP1ZoDM1CKUW8KRbbyK3h0=;
	b=jgdoud/Uw+McGMw+ssWfU4S1wGjHq6/QS+i7MHWPhwNTEo1RWjgoNWIWtkC5cfjomflz
	 yIrKTlfO04H3++jIT2RSGE+ihCCtxzq/zNh+KXaAzQikR8l8FN7T+nCYjO4//si7FGEYw
	 Fg4X4lPq02eu3AF1x4PTIG+e9ZyNl5LhT4nsIxJ++/uUtsfIaRp9UD49Gv7/5eYRnHnA8
	 62TB8KGrlRUtyLO8tcjIgLNAToK/uVwG5+TLKvud+PptfuVovNCES+ZQ7GX0jphq7MQ5C
	 ZwVhTLa51WwuWGSTiF+nkwxpHL7Rnw29PNwL9sNGFm2cUALq7nIp5WgGq1+QmclAMyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcjsoUf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A54606A31A;
	Mon, 21 Dec 2026 13:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcjsoUf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F98E1F000D9;
	Mon, 21 Dec 2026 13:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861327;
	bh=igOPQyOQp8p9gALdG8tXuaP1ZoDM1CKUW8KRbbyK3h0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcjsoUf7hTFMXAgRgBkgBymzRsw/XJGUjblTGbV0bPiHVL0wWV0FgcLbR+fqXzm83
	 T+7gXLtlV/KFm2oEnxnJIc4JvwGlF94vD1Ds7Bld2T5Oc1X15Xjk0UbV+x6VCy2FjU
	 IY0UKn8TpsGMvjsxbaqbenAmRME8GlgSe84peZGndwkwU8h+m6Qj4d3RRMzeOGfPxS
	 TGrl+KLUMbQAocONntHjuLLeL5XpNOpMKNQ/mFuo69pmELhfcfIRGRnMtWObS5wwI2
	 /x0jKckVwhIfvQcih2vkzGP6P7LQedIvlPHc50WS/1HQsEoWQ2wDsNV4ZYFGfOsvqW
	 mqtUV14JTLuXg==
Message-ID: <sashiko-outbox-281755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/18] clk: mediatek: Fix MT6779 onecell IDs after
 common probe migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akari Tsuyukusa" <akkun11.open@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok1FRElBVEVLIENMT0NLIERSSVZFUlM=?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221134402.3672780-15-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-15-akkun11.open@gmail.com>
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
Date: Mon, 21 Dec 2026 13:55:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mediatek: Fixes trailer cites non-ancestor rebased commit
  SHA
--

commit a1ced532411b2e9181c421030f44b1751eb3ee85
Author: Akari Tsuyukusa <akkun11.open@gmail.com>

> clk: mediatek: Fix MT6779 onecell IDs after common probe migration
>
> Migrating the MT6779 topckgen and apmixedsys clock drivers to the
> common probe/remove helpers stopped using CLK_*_NR for onecell data
> allocation, causing out-of-bounds registrations due to missing dummy
> slots for ID 0 and several unimplemented clock IDs.
>
> Add the missing dummy slots so all clock IDs stay within bounds.
>
> Fixes: fea303572802 ("clk: mediatek: mt6779: Switch to common probe/remov=
e helpers")
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>

[Severity: Low]
Commit fea303572802 ("clk: mediatek: mt6779: Switch to common
probe/remove helpers") is a pre-rebase commit and is not in the tree's
ancestry, so stable backporting tools will not resolve it.  Should this
instead be:

  Fixes: bcac5c88c254 ("clk: mediatek: mt6779: Switch to common probe/remov=
e helpers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221134402.3672=
780-1-akkun11.open@gmail.com?part=3D14
