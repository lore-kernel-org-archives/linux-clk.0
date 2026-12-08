Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757102;
	b=q2TcX+0BY/XXANWbJbz+4B0nm2cz6L8VNd/eG9Ibda62H97ns4a6fgT/Tu/oBn57DiKm
	 aCaUiBOibQhYRJpwDYJtmvMLV+kdWViZ/dCZpxeu78isZtcUIxb9obN7mIS2UbWCVNf1c
	 7Xz+VAftEC6Kbg3O9G6TgwipX1q53QHbMxm7qij+YAzBMQCzXJhDd+vFVh2hj25VVqbvu
	 KtNMy1PokwXbT8vcqX4WvLQuPtaRTJRHWUBS4UUoypm53Ge9mjQ4bk4wt8YKVQn0tkP3H
	 2I9zEPqGr+yBSVtAYpKEBQU4/N7vNQNpeBAVChcvuhse3PtJQ4UZz6Te4zOp2gMSmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757102;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6TQQjLmnfsR+zJir5jL3fxsGsZGjdGeh8dHlGP6oFsg=;
	b=vzEvfRGWvSOs8nGmdck2mN1rb49E9B4WhW8hYZhvLPXfwq9zDHVV3qDN0YY1DiG2o8Tf
	 Vk7qUT6gVOShQhQRUrjr24GPjz5wz5cGONAsm/zZtDtc2JUfxYwPFQJB9R1E17m9nIy2n
	 gmy+nvDMPPALcFFrKI/VKCrk3lD5iwy36SKeW4FjuzEZLLEbchbdgNr/U3YbLS43h6/c9
	 fE3SEi1PQAUuWCdN3iZdeYAAnezvxHJXZUqUsLp1KmP8obwsx+c31iNgUx0FSthdHZnaP
	 N0EA8T3/atOa7PgFRBMIaHIBgBsNMv4Oa1n84/xmENcErc2KYNGCiqRIZCF/2mtKPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUh4SeAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E668606A32D;
	Tue,  8 Dec 2026 19:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUh4SeAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E641F00A04;
	Tue,  8 Dec 2026 19:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757102;
	bh=6TQQjLmnfsR+zJir5jL3fxsGsZGjdGeh8dHlGP6oFsg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FUh4SeAJkYGdw3s9e5Kg+cSKkV9TjGKNzhyJCm0szxjq0EdWcECMI/LBESxgJUuo3
	 wToYs5DeMtE3STRdGt7db5V+LLr5bArCXLexzLtfyPQ2lBpH2dcIofSOU22C0n5opK
	 Zlz9beb18c6HpQYdWzDQUtXaxoak4yFfyKbNcDnKu6kPfQqX16/BEpUkUlOn20WJl/
	 VVXjIecG+7fxwkJ8wnGRHCLZXpVTBSGq11Vp2MmQTj6F5FPoN18noGhsV+p6YF3uCw
	 84rG5Guzvbq474d3vMCNEI0nyELnTmuSGiGMchLu02xMyXhWWFYJP1/wkzw7mnYOaJ
	 9bjRyl5Wcdurw==
Date: Tue, 8 Dec 2026 19:11:37 +0000
From: Conor Dooley <conor@kernel.org>
To: khendry@reliablecontrols.com
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: clock: r9a06g032-sysctrl: Document
 reset cells
Message-ID: <20261208-glorifier-voucher-4c394fdb60ae@spud>
References: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
 <20261208-rzn1-miic-resets-v5-1-ed858a6ece8f@reliablecontrols.com>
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
	protocol="application/pgp-signature"; boundary="ip9B+vgSykbvjv6r"
Content-Disposition: inline
In-Reply-To: <20261208-rzn1-miic-resets-v5-1-ed858a6ece8f@reliablecontrols.com>

--ip9B+vgSykbvjv6r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--ip9B+vgSykbvjv6r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhWaQAKCRB4tDGHoIJi
0jPDAP4uG766AuZrjWRTJ0OLz2lbJ87EqDpeJnbNGMRTlwREpQEAkUaY946X4sfT
9+l9TMCOxaQ08eLmyJLwNCQcOe6YNQc=
=Hdni
-----END PGP SIGNATURE-----

--ip9B+vgSykbvjv6r--
