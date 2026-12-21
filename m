Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881559;
	b=EHBH/ala/mQbK5vGJU48/hwI63OfU4cnyDKDUSFC9jPiJubfft/87upCxMvmEudyswoZ
	 FMJUkckzd20e9zSB7s/zBQ1ysL2O3EEj13xPTLHiw011VS5YqIcgz7gwPIGTje6GNQBa2
	 gfAEaKQ81QxNSQQ5a391YkEFQKIhjer6t10B30ncd+n3QSlp3z88TxVgaRCVc0nKxaCoQ
	 pcnLwVlyqxjPZIlKhSg5LIdX/TzIUmbSTN9ayYqp/xZHH9M+58JPGGoLny781XNOMmuIw
	 iVyHhIcpi6MW3q/mmtgkyNXcQl6skuo7U9iauH1Tv2ObKW9+Fdyr76QSeKw8YhP+7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881559;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/EOICMYzNP6qq7KemqJzRyxe6FUySt5btm0kblBAGEU=;
	b=fVrblsUQfCi0xbfCxZrtT4hbmHwz/oeUiBO1LntfnFUgxBcUoLx4nlbR/71thLt5BZBC
	 IAHem8Eiqjl5MkdPqJwUqfQ+DPWPAFuhFW55ysvyKyFm9SuyqmpZg3aSSv+hjtFhsuHp0
	 5tCrz9qkpUIBy1hQBY39YMOLcVPJa9wbKf72fULJNhXw6fNeqfUuCTOhbpVpftB0vHVMR
	 kfsWEVCp8tZCb9QbsYYhUiWgHHSqd8462huivq3xa0kcI65PvE185fRMJlPMSGtXwsWdB
	 o5TdjJyn67VP9UM2TA3X5yqFVwHWRdyOqGtVqUcGA3KmxezTdNSs1dIJ99orgHeXjFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lwny9/zP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC93A606A334;
	Mon, 21 Dec 2026 19:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lwny9/zP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924441F000D9;
	Mon, 21 Dec 2026 19:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881559;
	bh=/EOICMYzNP6qq7KemqJzRyxe6FUySt5btm0kblBAGEU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lwny9/zPKGOpIwKVJyyZg4DvXsNGdx0CVgoi77SFzNCpFsBCEFt+1lZ6wrsinLFtf
	 5L9FE8s2ZvuXPLLy5NFGsib9OSps6AAuK59JajfelVm3SXnmmI2nOOF7CQonz68r/E
	 Z1ct67GYQtahL4nXImtoh8upp8XdWRH1NKlRPM3Wglklab3lY4nipDLoTeblpJP0tv
	 MN2USkCuaVnn8RwAtGhntRYSxfQ5NNR/apOMhaLaAO9OotnxBcK/PwBCt3NgBFoyKL
	 mKlAoeW/YnEZ0EinIcLhvmrEbrwsyEiUA66RQlyTaDKx9efmveAOggbuE3siN4/1gj
	 QhhDWY1mq3DAg==
Date: Mon, 21 Dec 2026 19:32:33 +0000
From: Conor Dooley <conor@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>, Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	"open list:MEDIATEK CLOCK DRIVERS" <linux-clk@vger.kernel.org>,
	"moderated list:MEDIATEK CLOCK DRIVERS" <linux-mediatek@lists.infradead.org>,
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>,
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 18/18] dt-bindings: clock: Drop unused _NR macros from
 MediaTek headers
Message-ID: <20261221-subsystem-quail-d5dfbd08e6ab@spud>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-19-akkun11.open@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="iBMvZS0LNRVCWyij"
Content-Disposition: inline
In-Reply-To: <20261221134402.3672780-19-akkun11.open@gmail.com>

--iBMvZS0LNRVCWyij
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--iBMvZS0LNRVCWyij
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl+0QAKCRB4tDGHoIJi
0hEyAP0ahv+gvwT29FiiS/7A0T3DThhmuRUYOvrpzjKDmSXYlwEA1DPqqcoRM9wh
CtAsTPRGkP+073nGhl1BUarH15xsGwE=
=Cq4R
-----END PGP SIGNATURE-----

--iBMvZS0LNRVCWyij--
