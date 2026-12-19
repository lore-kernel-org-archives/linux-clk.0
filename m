Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695510;
	b=hKgB9uOsex66xtNefi35tlbXCEYX/eXEgW9OmSBbsCnnI4my+MZxrsAmlH24VSg+gNuh
	 np29cBDDzWUtUYdCOAAZQroxmwB16u0Si1RT24ulWDnWmiK/OPevhJg0RYfndJRf4qxr2
	 iZsFkwxGbO0MNkOCKCHR6JEnpNSBbgL2lOqQHiFfl4rnsUscIuxx8TwGiu+xdj6+xPFcV
	 /1tayMcgTyV9EDGlVbuqbxqMJdWTdRzC89CB/ItifbDlXBjx3g7Hc/k0Vz9URZsis90PH
	 /Cl8KecKTjL+T1IM8NEyzVjN3drEaPqwdqnS32KuD1/KpbOGi23V/YJ8o1Ez43lTlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rgp1IQ5Awj1mQSqUUyEFHijCwY4EMqu2qWW51dDh53o=;
	b=y337zUZVyGCqxzIy83gUp7LC9jo+q4+UtlS3tRz0R6oFbrhrGINh2Q9M4JLdYrkmSqMk
	 84gZHCMr2Bl369AvV8+tQcqDVr4HBXLooUVsh0B3ISaanrPMNTnalMzF2ms7k79Kq1Cwa
	 cJEoCQiUAEg4aLIxXcNhMu7/WndNCCn1GZEgINsHtK0MEo9PTnykPpM4n0NgNnR0jW+BV
	 6Hjm3HZn68G9kF6PIPt92b4SqIcC4WRq3AlepccjleR4km2PnOA+PMj5AfA3YWZisxJ6n
	 KXbXu4EYnEAH5B1EVwmiiODoGulyP3EdDtKznufLRFnG45hwSVHJrjZRHCEvWCu0wSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/QfkL4X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35462606A685;
	Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/QfkL4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456D61F000D9;
	Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695509;
	bh=rgp1IQ5Awj1mQSqUUyEFHijCwY4EMqu2qWW51dDh53o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K/QfkL4XTHWlgCv1mJOKRrtA4rJf/Wmh5Rx2PBDom5QMT97TOhdYGj+yTklWjWXRs
	 lKNFc1hxMDk/M2oHfWL63JxZ/hjlkxOQpgC581YNJvincFS+EAnEUAqDxT/4VuhGPX
	 yO6ozQPPfdWQjBmnYygVUX21m7WdLoeMqY9NVIlJn7v+JCKink/tHWpHhcxSlrZ9+f
	 60n/XJu9vUy4KcNkJelpY5cOJAEyOTLVVO3z4jgjpgc3QCXc2A9AVUMdChUrWaHPjZ
	 wyQXltWrzmOFlKYKburxWGseu7x9ZysdOhHQOc8vadgSrY6xjioyahfJxMk2Gdo4US
	 RUPu1Ecz/NIFg==
Date: Sat, 19 Dec 2026 16:51:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, linux-media@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Rob Herring <robh@kernel.org>, linux-renesas-soc@vger.kernel.org, 
	Brian Masney <bmasney+clk@redhat.com>
Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
Message-ID: <20261219-vivid-orchid-chicken-f7ffb4@quoll>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>


On Wed, 16 Dec 2026 11:42:08 +0000, Diogo Ivo wrote:
> Document the CRU IP found in Renesas RZ/G3L SoC.
> 
> The CRU block found on the Renesas RZ/G3L is compatible with the one found
> on the RZ/G3E.
> 
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




