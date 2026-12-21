Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861359;
	b=ZeRs30sE4BHk3gtxZrAAS8SgcqwBaxu1G+T0VAg2P+KK2oTYK5660XXPSqPwfB78IsT9
	 K6BTH5lgjD6gzpbWVTQmgB0C02KP1Rlk0czd7CqfVq0MbEQQwofSA8S/B1feV6kL83Q0A
	 2+Is3OjrJPYwRsQdwNJUwGtr1De4WxWjKuIc1Utii5QmsiqHajlCK+k5EszMlCZ674sM/
	 hOju5zlceLSZ7f0tlMoQ8PaqEun3n0APn6ZPibzEjSASbDBcnIexBJwXrf9U/QJvPOXBZ
	 tpjVjCB7TAg4yd1fjZ7LJU6fDPgcvHTHM1Zwt+zdYgkFXv1cEgSqO2luPiUWsGgndPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1LP927+p90oY6D/7EvamJ6M3bcQyoYoHfJEVgTmW1N8=;
	b=QkIn2V9//0pX5PiRufTOzFMP0sMK2ZpGnXKPUeCbl9MZnk2wl8AY1ONC72p/XFaObxyo
	 LwoF9cjwLLmIuvJzjaFXpLE9iNBQ33MYDiKfgNCUuKG7Bz0qgPvXJBCUMCVklt6jlx9MW
	 37MwisMKPiBlLewLyOJgwVH+sZXd/CAgQEIn1SOHr81KA0aGPFNkEFGbXRsi5ySZ7/pkx
	 vkTVHUjRn/VOHCEWhV2Ck/pOHreAiLkf9M8VU9v19bNO+ApTgandqZD8I2bvtBbpbyDFz
	 ofV2eLL+VKKTnxlMhelIlk0RUts/YTknOSwoZRd/6q5TTh3KC48jSmZTfBfufCv4JzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agMiNk+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CD5606A68E;
	Mon, 21 Dec 2026 13:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agMiNk+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706D01F000DD;
	Mon, 21 Dec 2026 13:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861358;
	bh=1LP927+p90oY6D/7EvamJ6M3bcQyoYoHfJEVgTmW1N8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=agMiNk+vroEkZ8imtQziZNxipvzioubp4BzFBHyEKhte0mr3g8142piFJg/9DiaO2
	 sGEmXyAD6yXeXjdojXuz/OtZ0NbCrc1HBcRKHugfgSHt/m+Nm3EycQvX0JsS0B8UIV
	 mlcIw7jPe6GxExkj+oZAhWgTcik55o4vuYJIdTMVFbO/10BKvIa0PjF13nbqKXZojp
	 czGiGAX2dVZriBHiUk7VzOa75DKnhS3Gpj/kQr5QttG3FrhPo6P/OaXwnFRXFTbU64
	 iPUnMywfH4zCb07hvuWeAgR+93B108LkGolY/Vc+4+9ZncUIhY6cSyo1cg9b4dtwvW
	 AC42ju52GQH8Q==
Message-ID: <sashiko-outbox-281757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/18] clk: mediatek: Fix MT8135 onecell IDs after
 common probe migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akari Tsuyukusa" <akkun11.open@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok1FRElBVEVLIENMT0NLIERSSVZFUlM=?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221134402.3672780-17-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-17-akkun11.open@gmail.com>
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
Date: Mon, 21 Dec 2026 13:55:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mediatek: Fixes trailer cites non-ancestor commit SHA
  3dba20de43a0
--

commit cd7b884bd99073a96f978e52163ca11c5c5e69dd
Author: Akari Tsuyukusa <akkun11.open@gmail.com>

> clk: mediatek: Fix MT8135 onecell IDs after common probe migration
>
> Migrating the MT8135 apmixedsys clock driver to the common
> probe/remove helpers stopped using CLK_*_NR for onecell data
> allocation, causing an out-of-bounds registration due to a missing
> dummy slot for ID 0.
>
> Add the missing dummy slot so all clock IDs stay within bounds.
>
> Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common =
probe/remove helpers")
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>

[Severity: Low]
The Fixes tag cites a pre-rebase commit that is not an ancestor of this
branch, which breaks stable backport tracking.  Should this be:

  Fixes: f1131aae2cc9 ("clk: mediatek: mt8135-apmixedsys: Switch to common =
probe/remove helpers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221134402.3672=
780-1-akkun11.open@gmail.com?part=3D16
