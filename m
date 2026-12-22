Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933264;
	b=WPU9a5sAeHNpFL7mw7XF/ryaGB5riMbgsrzCWBTdKeTNe/ciI8m1y3kJsKAatkVfY0IC
	 Yb3JGVup3miROExo00x50gZ2QOaoRnXLsCAgLtfVe5/LEMtptmJ4B35orC8DXPKFFubAp
	 lSRGEZTaMU6vaS+qK9Yw6FGdnz+q6mho4WFA3QskWjboVxsoOKAcRFR75DlsPkSUZOK6J
	 m98FZnFh12OKg7SGt6Q7bJiMyJI5gsT808xkgmBoJ6ALqPTYI2N6O3fXzfMEzFG/zZ5zk
	 iwIgy+4FbPPNFKkqXgm3EAvbuaEX31dlH3lg9nNeQnIvhGsISPlH00sb1hI9fVZ0CSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
	b=zAC4H/k/uHbsLrkwVal4+X+PnhQx/7952SWtRyvBnu0LxoMhO0uy1ukbzeqDeEpJISya
	 RuPc298zzLGknijLPZE7aVbyumDyX/0PVehQW+W0J7ivCi163E5a+eJxVWCSDcIK8gZqb
	 vnaZnqsKBeTO08tpy72IGk/3KjRg4ibdAtzv9r3MsxadoB4UO1X2QgbHaFrzhsCaz0jrk
	 pnDpJLPTLLcDaTTvt45rWhDOrHMcWvlnDfLJhw0XJYkzrKf9qDpSLkZQ2g2SoNU1ET3Ef
	 w5Svljr4o8m6ACC7PeYrzhPvgVI+kY3Cqxt8zrt+5RZPo3WCJoFUVvoS7ptFV/9NyKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE792606A333
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 09:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE792606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso525811f8f.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 01:54:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933262; cv=none;
        d=google.com; s=arc-20260327;
        b=om+k8ykK2q4UlFOjQ1EVNuCWQGwPIBRxo72b6hcIIv8k8X5QkzZOOafAdwv5aJzEAu
         Ob+7hRcUXTyM1XN64jCQtEA5W31+wtk3idFLbgtR6Tv1wSMR37+mrj6KtuC+/5LurDvR
         j9i9cCgESANhdzWrwjpW9ON9j3chqlFK5cG78k7iY90WCyKEgg4LWqTqwNmTsiwKOYAS
         d8lLTUDfLFmYm6pb+LgheSly0XBptQ7QgfJ3q0/tJMXmpsBhNRP0F82Ri0NXYBEpt8dm
         TsBVkKLLMYYU0dTZkYDsURph5tAf3OWSvA18Hl2/80YY/2qgr1Okzwq9FtsEfTAzBuQ5
         Dp8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        fh=EuyPUN3QmM+GY2zlwR6kH+90L3PpAPSudE0gS8wuYRQ=;
        b=SrIbmNlYYTyaWhfh2k/qocW1o5kOKQpC+oPtq3uSrDpsjE0L5Se+1eSsLhw+RD04mo
         d75E6ab+tvPopI1cViwvRIUjgAVljCpBvNVOWdYv+tsktvDeLu29FFMZPz5dHmIX2CxQ
         +x6qwqqN7nHbc+lLEgPfYdUGSZSg8AOP4xVU7SvKMHaOhFpHE9tJLKd8X/+ZN1markdf
         50ECSh11NCdjP21NHyir/nXMzRjCdZYvJ9ShZ7mQMqpcYP+JrqLbSYji0OlKhfVauATx
         vkNGbhIOosCcVFXU2lMfdzUjipKfbR//xEhubdk7K8rV2VGn7lCWCxp12vgaeXAdB5v0
         2/UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933262; x=1798538062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=U3x1N1pU2DRoM6S71+L/zdX2JSzevm3mWzQ/LQBiStu8AjkmuzjmA82oRuI/zKLmRl
         tA2NrdHk6/Ysxm6A44L+vcGlxqEWE34ebaV/TRPsntsfCzmAuTgcper1AyYUEF0iVQ6k
         /ld76zq4Vitu2eTm0ZIwzxrHmHOUopkBNZic2ZzTlCLDHyYR+KDbzX4GVROYSlInk8Qn
         RJcDaAHlr9ZvZf1MfM05g9ITqA5tGChq48kITDQIjUOsTFh+dHtDxD1DHQf+St/NjtTb
         93mGaXBu2zA99nZBDU9xGnMDwG5F/CB7RN88QN1CDoPZ95Ue4i1SdSuDnL7FZi58JLHu
         UIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933262; x=1798538062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=EpwX33B3/UcSdjVtr+1hXl+zzpLKQ2v4f9sXEZuTAVw8vhLh77BQpqTDu2I9Azx4Ga
         wI9kmmPHT3vQ+alL1bHl/sSMI951PXUUcK4jaZ8+uRVCRUiM2V8/BSoda29O1CP39Co1
         DkVR25y0oRnSB4C6nR4pr+6jOIQRrmrKLgUEq2gx6mBLTBrpfuXS5rUE2kTeLwfQvh1i
         cqt3N6EK5w++2zXZ9NidBc/9Ly9d2Cjwq9VNpeZzXAToiXgFC9xCuIsjOP6nDOfyiWvb
         Z44x5NBh+cR4q28jT7RlJLXZC8Lrln1JeNMpx5D2dZ5YMJb8CQAX8TY5UYNX7lvWoTKq
         eZTw==
X-Forwarded-Encrypted: i=1; AL+hErELjUURdFyfrIVBFC8WgXPOtmSYftZBSrO8zW4RYuNFb0cTUrR1jhuKY5NEYkwDrZhEt6z1GL/e40E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeqPXrKhhNJPBGq5kFo3GU07meKipOOGb+1vLFQzPLMrHgjm7T
	UvGJdfnfJ2vzek0TVHBMuso3W9kXoIdwFZMiuOYJlhwxF8azFlGjH+w5gKIwS/J2qURuuXsVzg1
	aST0vGZp6L9Q2asl+uhywYiPd3gNhugXFGhlli/4=
X-Gm-Gg: AZFdTZckp/gVRjDWjSPdzjvPGyi9I7Yq7LItpI65wM1TN+rkiyUshAN9FfMMbg0PtNM
	t/5h5svonCMH41f/rNaIhePhoYBE1dksctw5Cq0aMYmVuqrKmE30k8XIvqeXhK9oD2As/3uGK/t
	FWSf2d6DSPiJ1ZdxzrWbAMX+6VPCQgyZtR9zxipcG2jz2OZOAD2BSChs2pC+uoud1IlRhpLLbcZ
	BQQX7LTlpk9nD6b5Rba/6HAzV5oOM8D4K2qSBws8RB1ybJ38RJnh2ecj1xbmJq5naqi5EiGaj4p
	uzwhCgCZZqW85Ip5ObjDXRSCgt4Nlg+TM+E5ALk1tN5I0QqySgx/RPdwSph25mFfUhw11LNuy2i
	p7EDNGi1YFPe7mG4v0AZ3TbgUZBx2aePpFOTowTZu7xs72NIVl73lUapJvCfP4JzdVAp8hD26c+
	bICIdvBbnKHryBe329REDBNxF0OFQRNnonE61MtcwiEmYzSiy5a8UMqddaPhC5IiWridxZY1SKb
	rE9glkHag==
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id
 ffacd0b85a97d-4f00dbfff8dmr2588581f8f.23.1797933262181; Tue, 22 Dec 2026
 01:54:22 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 09:53:55 +0000
X-Gm-Features: Aa3M54qQh4neDypaemFyaOF62YZx70TfAkdLcNZg9bikIx-tb3tJ7m-IB5mIiSA
Message-ID: <CA+V-a8uQA2BFrW2ftHYQJ3XzO4ymOk3O4REbT3bBWMhuJqgDZg@mail.gmail.com>
Subject: Re: [PATCH 2/7] media: dt-bindings: renesas,rzg2l-csi2: Document
 Renesas RZ/G3L CSI-2 block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CSI-2 IP block found on the RZ/G3L SoC. This block is
> similar to the one found in RZ/G2L platforms but requires a different
> set of timing values for the D-PHY block, supports higher maximum width
> and height in comparison to the RZ/G2L, only supports up to 2 data lanes
> and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../bindings/media/renesas,rzg2l-csi2.yaml         | 23 ++++++++++++++++=
+++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.y=
aml b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> index c5c511c9f0db..ad78b662f9a3 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> @@ -27,7 +27,9 @@ properties:
>        - items:
>            - const: renesas,r9a09g047-csi2 # RZ/G3E
>            - const: renesas,r9a09g057-csi2
> -      - const: renesas,r9a09g057-csi2 # RZ/V2H(P)
> +      - enum:
> +          - renesas,r9a08g046-csi2 # RZ/G3L
> +          - renesas,r9a09g057-csi2 # RZ/V2H(P)
>
>    reg:
>      maxItems: 1
> @@ -133,6 +135,25 @@ allOf:
>          clock-names:
>            minItems: 3
>
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a08g046-csi2
> +    then:
> +      properties:
> +        ports:
> +          properties:
> +            port@0:
> +              properties:
> +                endpoint:
> +                  properties:
> +                    data-lanes:
> +                      maxItems: 2
> +                      items:
> +                        minimum: 1
> +                        maximum: 2
> +
>  additionalProperties: false
>
>  examples:
>
> --
> 2.56.1
>
>
