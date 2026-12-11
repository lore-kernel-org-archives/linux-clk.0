Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975481;
	b=w8/lqHPxhN2Yic3fF3fx0AE4kqfQaIlr7i1co4Wy1QwblPSDemm8iLpShng03kEA7fir
	 vu3Sa8SUVfeWAAYlb8HxOpr7u19JvpXuIXN/vROwE1go2EoIrDnVyfJcm4nIEHP1xkbkg
	 gXmQ+/+L/uFw03b9T6oX1UP1Sc3dqpZ5tGbRmpUjpGhVugjWttl1D9dmsslAJD+U798S0
	 j+XFzaoUepis8WJnbckf+Ooz+gChJskcQPu6Fndue4x/3N1T4dxxKIz9eAA9Q0pzMm0v7
	 gchHTqxj53iy5yUTocCVvbeYYX8yisN4Sz/y8hwSLwAjlPodpXoOfPQUiNwSafJkKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=28StBuLLvH17lCrwdPRWXs6TQaqGflnhdqPq1Z4X09w=;
	b=CK95GvVhdIP/HfSdGd6vZsnOx+jJBDnZISDWJPa0ZZKUiUA2F2/8c9jJpmQ+6xK3xFg1
	 +t/Ak0L4bLVfz/W1WZSaDhIHlKZY/NDgjSX9ng0GwIwnMv+QgNLq61dT3NYbf5Q++AfQp
	 Rsnk6ILYTwV93P8dBnT4qYriKRnvkdKJhsLku+oDZcp87+NfE6mGji65hXUQqAdeGRhb7
	 Zjv/X9hokswH0gCxIcHxbALNOXDQSUE4UWxbjIXNFzIf0qXmlDOXa6Svr3AYny0ltR3cL
	 dKW1K5KWNXGj6jvu1yi5Jxc5V5kXs3QNwA9hq28ilu2Sv824kdKFGB52xwV9lcamNrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF1DCTOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814C9606A31D;
	Fri, 11 Dec 2026 07:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF1DCTOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2201F0093B;
	Fri, 11 Dec 2026 07:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975481;
	bh=28StBuLLvH17lCrwdPRWXs6TQaqGflnhdqPq1Z4X09w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gF1DCTOeDMj8iLXt+pW9YJcWtQYWw7Z536JBPR9uba2+Kbh/iZKjiMKyVQonvg93z
	 59/iMOhCK5SHDH8MartB5XoG4+Pjma3woqq0CjCcBVfSrgxTafVmT/txEEg/ZTq2Qc
	 5io/x0Qcrt5A1ESs1DxmwczIofsYp5B+PBdKNugfNw06ISJCNfqTEBMbuJXh48lK+X
	 W+GdR7pyTtcabjBSbzkTC2KqqtMjp/CqKKXcgOqy43ec8cZ/vZMEzIdAhHLzU35VKO
	 FnFSX0CxBsPaO5hh1/+rPe0BSl6OcW5E+MKS+IPNaY1Ivi9OdFPR6y2NfdsIJgGwot
	 e3GezKIbSWyCw==
Message-ID: <sashiko-outbox-262815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] dt-bindings: arm: airoha: add AN7589 chip SCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Crispin" <john@phrozen.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211074444.1685895-2-john@phrozen.org>
References: <20261211074444.1685895-1-john@phrozen.org>
 <20261211074444.1685895-2-john@phrozen.org>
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
Date: Fri, 11 Dec 2026 07:51:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: arm: airoha: an7589-chip-scu implicitly allows
  thermal cells
--

commit 151a3dffa8d81798e8ef00ce3ff8480d9fe62006
Author: John Crispin <john@phrozen.org>

dt-bindings: arm: airoha: add AN7589 chip SCU

This commit adds the airoha,an7589-chip-scu compatible string to the Airoha
chip SCU binding.

> diff --git a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu=
.yaml b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
> index 4a10d024f5fa5..a0b9c426a5956 100644
> --- a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
> +++ b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
> @@ -20,6 +20,7 @@ properties:
>        - enum:
>            - airoha,en7581-chip-scu
>            - airoha,an7583-chip-scu
> +          - airoha,an7589-chip-scu
>        - const: syscon
> =20
>    reg:

[Severity: Low]
Should airoha,an7589-chip-scu allow #thermal-sensor-cells?

The schema defines #thermal-sensor-cells with AN7583's sensor mapping (0
bandgap, 1 GbE, 2 CPU), and its if/then block only disallows it for
airoha,en7581-chip-scu.  Adding airoha,an7589-chip-scu without updating that
conditional silently allows #thermal-sensor-cells on AN7589.

If AN7589 does not expose those same sensors, should the conditional also
exclude airoha,an7589-chip-scu (or invert the check to allow the property
only on airoha,an7583-chip-scu)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211074444.1685=
895-1-john@phrozen.org?part=3D1
