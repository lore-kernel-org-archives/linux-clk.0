Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413682;
	b=lVdQUuHnVqB4o87GHZLc5MEZJn6a2qF+iKKvylsRY3oG9r+idrBT6HMvnIKH8pdtTCyS
	 ciz9N48TCzkQ2o9FCTahJxTRsFVcgTQjS8Todn5SC5pP4DKF78FUnEcChVXKZFGCNcCyG
	 FD9KqK5IMnB0i4rmksLRBEa/fP7FQWaVPKKirO1I/jDT7rDEZ5W/44205e5YFRTk6f/h7
	 ljKYSx1uxTVeN4u2z9tz+ivbYCTsnuUgc0r3//2hi+YGD69Q6qFo6G4o1cth6eHbobYSk
	 PZUK/L9QbaG0NRx82KD1P2XYGfbjypyZvgWiEFafff39QnFm7Hzd6hQeRqtbe620MDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Lja3V2Vzx+5r+UDvvGMS5qeap4hbk5t0Fem3EPZ13A=;
	b=Wc+2rZ8/5bD4nRUwsa33egd6DadYYR1CGCP29v8fqX6PhWZxGuMtUj3S3NMiiNObNKot
	 mSWQlh76jvM1jns4rCedVh12qNpzb4dyWMcPqPF5waS056um3wK8BV8USxew+S+BOMP1r
	 T7k91aj2bE/dxcSguUuakIez/x3h9vampxzEa1rGe5X0iXifMebquK52KZsNUXZ0WQeau
	 fr7cd+SAr2y5MpT2tqEeKKTvH6Ch9HfJH7Zr+ZDXW3F6XWnxPMemBZKMqASmbXzGtcWNp
	 qsionW8nzdyzuHPaaUxXdeF/fEveVBqpnsxGq/cMIo2Wlr1RRsEK5e6rBE580ftK9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr4dorqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55BA606A31F;
	Wed, 16 Dec 2026 09:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr4dorqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208A61F00936;
	Wed, 16 Dec 2026 09:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413682;
	bh=/Lja3V2Vzx+5r+UDvvGMS5qeap4hbk5t0Fem3EPZ13A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gr4dorqI5BoIjqndn0viVZtZzafQ/cfGrBljeDOI3z+jZrRwUVmoQPeqIQJBWrM4n
	 ITtZtwjqhbKRGwiUQB0uBucPwOTfE6aQ/39VdY0iDURTd5L6yBLSuU6sZF5MhO3gXK
	 caXLh/hmNhjmU7RvqGTE5QQkWL/NoTiXWINHN5Xh1nLyPXEN3WE1hcWLTT/Jf3Ktc4
	 p8QD9RPRokMrT+M/hgAb3aIYnla7rT+zQykiw5xUyEZ156y2f8xjWsPnmevSVvKeHM
	 W1kHpn/bx2jiiwrAP0TN1Ck+8vLiVYD72CWz8WV8FdZc7AC7CAxPe8wLRSb5AaQKQh
	 lL769hW4JHbcw==
Message-ID: <sashiko-outbox-272649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216092127.1096401-2-angelo.compagnucci@gmail.com>
References: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
 <20261216092127.1096401-2-angelo.compagnucci@gmail.com>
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
Date: Wed, 16 Dec 2026 09:34:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: wildcard compatible and non-existent qspi
  reference
--

commit 3e10474544632ae238368bf4d681a95823752926
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN

This commit adds the Device Tree binding schema and clock ID header for
the SigmaStar SSD201 and SSD202D clock generator, and adds the new files
to MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen=
.yaml b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
> new file mode 100644
> index 0000000000000..d479c73db23dd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
> @@ -0,0 +1,80 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: sstar,ssd20xd-clkgen

[Severity: Low]
Should this use a concrete SoC compatible such as sstar,ssd201-clkgen or
sstar,ssd202d-clkgen instead of the wildcard sstar,ssd20xd-clkgen?

Documentation/devicetree/bindings/writing-bindings.rst advises against
wildcard and device-family compatibles.  Sharing one dtsi does not require
a wildcard: mstar-infinity2m-ssd20xd.dtsi already uses sstar,ssd201-smpctrl
for both SoCs, and the newer RTC binding uses mstar,ssd202d-rtc.

Also, the commit message cites sstar,ssd20xd-qspi as in-tree precedent,
but that compatible does not exist in the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216092127.1096=
401-1-angelo.compagnucci@gmail.com?part=3D1
