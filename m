Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004053;
	b=VSY7EPRPWL9s6ujS8AR7hISW0IIMjvCiymZuH/BvekfKRoV5cZCFxoEv3NbEfT7yLXCW
	 hONeyEcTd5Xm/2PgvjE3z/m8KJAiDJUVF0ia1V8jiem3HXbn6+R9sk8tz+fEhFLbGaDSO
	 bSd9ZMKSYFkiCNyiFwTmcnLXvesxyXZIVTAhCIvSrvSrI7dKCpmokhdemEPtqLG3cqauU
	 HTsQopgSgUZOUqoa0DqRE5jwmh+pHayFuOaSUG5sY+pREp/rmiSi+aRqLkAPzsoYeRKRu
	 uK7D4pueG2k2VhYcnq79LtiRcRRU4HvJ6Oj59LXDLRenQJyTPDILwIaBBmrR1HV7oJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=621ajdo2Yy4CCsmP4FY2Gk9qW7SRx5ID5jgerffh8Tw=;
	b=I3s8WOV4X5A6UgCFQ07dhjVPAXdRwbM5O9SCCubRcB2tJhbm1/L7okMzRKwIlAvLug6p
	 i2XLUCPMyRv68l42a66tDA6iWxb1Bl94QC9XHZDdoNctZNoqJCkNubv1hZ+kQ94CokrCl
	 bBERHcjgEwFBu3HNfIltSJnlm5AlnaUx4hknEyyc1lvFleGVkGWTnwXnzOrY36+dGVf1P
	 7xuKu7qa9SbFlKUaioXo0C8tZrizJg6OKDOYchZIPpLMd2E8EoTokojb88F8E0eEgfOAq
	 WMKeTuHPhuPlkZQ833aG9vZWTzlJHnHxcCcZ25i2BHCp8BteX5c278GqSKAvTbTap7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwpeG+O2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9841E606A31A;
	Fri, 11 Dec 2026 15:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwpeG+O2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1776F1F01563;
	Fri, 11 Dec 2026 15:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004053;
	bh=621ajdo2Yy4CCsmP4FY2Gk9qW7SRx5ID5jgerffh8Tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SwpeG+O21WJifsHe9bivp/kcg2Lx8a6yRKqxGpSmwUAFTgcMkBHb6PNAOIhiz+CNq
	 tJAvABZuYYhsnhWgvnwrx8GyTLNQZhRu63+/2xDpk3FkTGrpHKkRhgB4GXNsLCo+ts
	 sZEQgSPuLEkdfDYvLo/gHRNCTMBMz9Zv1Wcvz6Hvpl1gGewA3ITp6tlzRX8uNqMXz3
	 flvqespL5x0oYU0hUKpsLDKDnkFcmrAjX4A2jI0jdBKNV8v/pp9JGveZaertNXlClL
	 iw4scO1iQT3rcktrjTUMVn+VHPYJaDbgiPcJHq5kd+FyPAvyxJFaOYVNU+3ZowrGV0
	 TNB5zMS6YZyFQ==
Message-ID: <sashiko-outbox-263865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
References: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 15:47:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: wildcard compatible sstar,ssd20xd-clkgen
--

commit 381a404b6512b20bdfc0f0e52378aa7df09c78bf
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN

This commit adds the Devicetree binding schema and clock ID header for the
SigmaStar SSD201 and SSD202D CLKGEN peripheral clock generator.

> diff --git a/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen=
.yaml b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
> new file mode 100644
> index 0000000000000..5afb12e98e1c4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
> @@ -0,0 +1,79 @@
[ ... ]
> +$id: http://devicetree.org/schemas/clock/sstar,ssd20xd-clkgen.yaml#
[ ... ]
> +description: |
> +  The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D makes
[ ... ]
> +properties:
> +  compatible:
> +    const: sstar,ssd20xd-clkgen

[Severity: Low]
Should this binding use a concrete SoC-specific compatible instead of the
sstar,ssd20xd-clkgen wildcard?

Documentation/devicetree/bindings/writing-bindings.rst prohibits wildcards
and device-family names in compatible strings.  Locking a wildcard into
Devicetree ABI risks ambiguity if another SSD20xD variant differs in CLKGEN
layout or clocks, and SSD201 does not even carry a D suffix.

Using a concrete compatible such as sstar,ssd201-clkgen or
sstar,ssd202d-clkgen (with matching schema filename, $id, header filename,
and macro prefix) would follow the binding guidelines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211153336.1657=
776-1-angelo.compagnucci@gmail.com?part=3D1
