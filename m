Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979547;
	b=vO4P4CYGYt1X9VbrmHXxieIY6f2mEDNCArCZaq6Z3WLFJzz2O7l4nvOh3urYVrP02PAF
	 9bsz6uw9Zw+ob1/4Zi1PBMp0dD6s7RAv43i3O4qCtCRi3aRQxXviu1vmP5R2gxIEZRk3o
	 ksXGh/oBoW68a/NY2SJdERsr0LBlqsUGpaVvlP6nQheBsDtdPfetq1+ds/bUS1O+NaGuW
	 8ylZgt1q04vdiJBSqJKZjkKtk6yivAfAsW8Nlj1npc/MYM937RAvAtxaHXYurWAORjIva
	 lO1BVAUIH03/jyyHLm1uUkeysZRln6TJ03uwa9wBCktcEbgEzBhwfXO9qfq3F0hQFBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
	b=S2mn4sFe1uFxIU8oRve/0m1PvENeXD1cGEhFHAsyH/lw7Qs5xRnqsXj0G4+WlwHcgJiW
	 eZhrTqwZQq2y2xDnXXFOXULzGDSnPulCF1+BMSH6eNHAghpY9Qb9sphVDqnsgaEPDizX9
	 MLMW2SBq5Q6O+Litfphp1Iz+PHRRAylJpM3BLzhkTOWNY6UZJepsYKcPZAjJUVQeXj2tY
	 GEYXMsK1zCVpOz63WQP5TUmbL/+J04hjAXQWDbgENvFPDFxq20/fJ4LEv0YWn4N4HZ6pN
	 1+sdS+twlNs88UCQSii+2QmkfrMixz5xW0fvXety716sup2TbfibkhNmbPNQp3cJ0ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=mUSZrUtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E64606A684
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 08:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E64606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=mUSZrUtT
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so606868c88.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 00:59:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979544; cv=none;
        d=google.com; s=arc-20260327;
        b=B2exHxTcytUMzbfrAuXFp/k3jVWbXBsZBr03jN0YsH6bOuF0zm0uhaCKnuuQQQi0Wh
         COOPC1yR94ve0n7hOzR/XKf3YZOa+tjxTf/zLlFCNn89pH0332kApd5G3oMH0DseFLRC
         TGxuMjgknREZlJ6qeuBd+L8f+aYaMG/YmCt5v7achSOoZvDqdNhNpyQVXiNFty7mmf/S
         MJ62wm1bL8gRMaOa7ZO9tNcXaBRrlqd84XCjdu4r3XAVVEZFBTQw78efub7I3IRsuWHO
         ZqbfyIK+8yaQNCPduRfnkFS0BosNS5CPhT898RoE0pv9+xnt3aUk5zmloijD/jPreK9N
         rIjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        fh=lGv8ANBJDrsvOu7ts9S5BP1GcnJydAPJXahR4QGncBk=;
        b=IG7eePgwZo2G6scnVpO6u2vnsBqSTNzkHYaX7ipMnihqrvg9c/GeVmLF/GRI/HTQix
         PQnaK29yaR0+lxYzqdQDef7EMG924eMycNn2rC3e4iAr629AXBm5R4dXm3hPvnGeUKGu
         JdeovM63/j2e8GMSlTF5wZZ41qkeUz92CBA78pk+RATXq0lKmSKNBcnL0SWmJ8tpt680
         i5W4cCqLlMeHZsnMbmVZP480+UymZm+DT+d3qemEbPl1hf4qyvSwF8qfJ0P7YgnCLjiI
         Ww9aE/PI6BRyLp9j+620nEDXq/7jig+bjpXa56Crqzhgo6VLGvYg+7Dpwco7UbetzhkN
         pXsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796979544; x=1797584344; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=mUSZrUtTB21jNVuuTzZSB0TGunMYFSRLWUxAu/3cejBEm1jfxsaEQ7cL/3e4wKCyUJ
         31i5Mvu2t6Y4DLotb6peFAZFpBH78u8smYsNL/kEFUBTkRFgdtHlQ77CS4tFValV52zw
         7KjOIHl/VqMcpRzRgbeefxNH3Eb99o5+3neIo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979544; x=1797584344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=HpJuiY+98S46uH7pwbJTmztGy4fLdivsH0OXuJUovdgqxeD0H23UqmbK9pi5sLiUXB
         YfZ99Aizl2PAs27iTgIRHqEiENRWWWjz5ZFNbi1tmHK52ZuL8pHmCspSoIhQE/Nx4jkj
         3odNjPLO0+XUBJpLoFg+emiq4GDuWufnpfqAbAM/bc8ZVlFLYQJsQfLtYF/GnOZxAVr2
         JVC4eSdLwPDlZpVX9Jg/1f3dT0uDMmCAHhlMKEvCAiyPVOugRvC3Gz15u3JfzbRLr3/l
         cZG4WahyXN6t9ttQbVrDadyRFFOcrf2CIEuSRyHNzK/hntGeUlHV6cASSwb3fsqeh0kn
         DT5Q==
X-Forwarded-Encrypted: i=1; AL+hErH6UlxYZIfQxls7JNP845B0+A9bQw/hGP7yvUuNcCga9bOoZa24cu1vxFE4kPanBxNdJ3brKL8csm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4WLyzgxf0tGCR5O3NUwB/6j5VvPN5qoKFiN152wq+imVHlh9r
	treQLAzDEbW7M8MDIU6NVgncPzksCWt/G2o1tpPsdIc3HRd8K7pGFxVH/OOadXnoKJF8FuzeTVt
	6a8kI7QqF1sO3310Tm8sHd5avDYn0d6l8xFdpBbi+dw==
X-Gm-Gg: AZFdTZfwDlCqrJQ+42r0np9DLmViRWziJ29TKiMgd9Teae+GhQu4s2Z1DAa74FOmovc
	AHYKwCST0/sR0EqQGH3z7raR/AP/wejWjl+YzJTUVoZTyFJM3txmNs5XGgo/KXCRylXSq9M6TA2
	Oa3AbGGTEYw1XZhSfX0zONtsXx9q2jt7bLATD5fBa05SoH+P35yZxOUw+L9MENWzHifge0fOAQh
	EzSJd45b4PC+2o8h8CpBFQVbrhH/Z+HhVxJVx/6+rRNW1a7GxHQDnrVGF71n20U2gHVvtqj9lzB
	xNFGKl6a1/d5lxUMxnmB0MUqVPdBEfzd7V4ktHpspQ7oEGFCnhJWMlPR1VIzmQCksT2HLdhoSyH
	GeDOVrVR9cfqtEK+EiZcK1zQeNaWUFZQp6FmOhfaXtrb6sif/Z4Q8lrYdfdsi
X-Received: by 2002:a05:701b:450c:10b0:1b5:ece8:4a48 with SMTP id
 a92af1059eb24-1b614e1c806mr1719913c88.15.1796979544097; Fri, 11 Dec 2026
 00:59:04 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210082710.7-1-emfox@debian.org> <20261210082710.7-2-emfox@debian.org>
 <20261210-aviation-catcall-6e911dcccdd3@spud>
In-Reply-To: <20261210-aviation-catcall-6e911dcccdd3@spud>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 17:58:52 +0900
X-Gm-Features: Aa3M54pkwMQRYKYleiko65RKsDUZ5cQDhoPGUMwUdOijuF1ZiLEmDUshMqVKVmw
Message-ID: <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
To: Emfox Zhou <emfox@debian.org>
Cc: Conor Dooley <conor@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Romain Perier <romain.perier@gmail.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Fri, 11 Dec 2026 at 03:54, Conor Dooley <conor@kernel.org> wrote:
> > +
> > +    emmc-pll@1f247e00 {
> > +        compatible = "mstar,m7642-emmc-pll";
> > +        reg = <0x1f247e00 0x100>, <0x1f201790 0x4>;
>
> This looks wrong, probably the "gate" register region should actually be
> a reference to some other syscon.

If this follows its predecessors: There is probably a power on bit
somewhere (pm domain?), then a gate between the main clock/main pll,
then maybe a mux to select which output of the main pll, then the
clock itself. The clock tree on these devices is pretty hideous and
wasn't helped by some of it being in the devicetree (so I could
decompile a devicetree and work it out) and drivers manually poking
registers for the remaining bits.

Maybe looking at the devicetrees for similar devices in my WIP tree
(https://github.com/fifteenhex/linux/tree/intern-miyoo-master/arch/arm/boot/dts/sigmastar)
will help?

Cheers,

Daniel
