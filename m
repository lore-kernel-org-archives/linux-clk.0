Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797941255;
	b=gMj8nVNhRRLMGPVuxh3pvrUITiDZl6UMbvt9E/kN2aoflIcy+NK+sjKqTLszpmBzRrs1
	 AsY5aGIjCZ6zgaDNUh+OS3Cak9YVglFu+wAy0NcS2e7F/v+uhdr3ZMR/XG51FKmRluWVU
	 BYARyw5MQkrlEH/Dphvr0oLDXahJz5O10Ir4VPiyxVII9CogHMjQVTuMxEbl/F8KVh0mK
	 YDOHjzTgUhgwqvYGv/gSLkg8XTyRHnPI8Rw+HiRnGnBtnItckF+a+GKOkgr3zH2z5LBa1
	 wiXA7gSV7tVBBpfi8rvNJZKHyEoWsUwDFNdxWXqCP7BVbHQkVvrG24qkOM/EeI+qIuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
	b=D2mp+C8CtYIRw6thzVUlYgKzws8tecIf8Ov/dPEgmhp5tL2XD7b9UezBDkofSL8FZnhF
	 hplDmUmPsEPtL5O7brNz54rbtaJrZsV4uz74aW/l+POjz24xsi5uZ8t3q4J/fC0w8p5mu
	 cT928f+WO4+sDVva1m7w+fRN6A3g5Hdnsmptesz69QvYIbouHDbAPGhARjIoipOvVKUJG
	 tiNSwkNBhIgCk8pE4aFe8j/rFCYT/vt0zt4lAvdYXJcH6aUElCUf14LMRDLAjukexXooh
	 JAb2zCTcfaZBu1pauxdc7+RatBeJUYnPQUkCP4mbTQfH5xLAueMILsO6WvNN2RbIsTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs;
	arc=fail smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB2B606A333
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 12:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB2B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so554915f8f.2
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 04:07:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941254; cv=none;
        d=google.com; s=arc-20260327;
        b=VEceP0vA+SX4GdRWet5plofCrYglcTw1sRU6g8DZwQmIDFAZeQ87nZ+asurrq4VyFG
         lnY7xvVNnin+SHc4a2HUDjR+Oo5KAS6Uu07aO+WxPEQm0gSZYnD1OU65zE9TIHWj7Q2Z
         bPurVMw6KcThOY/PHjKb/GY+YKkfO4HbUACEt+5cCeiVtolbBoMRUNMJEWmpOGWBA3Bd
         nqH9glgncm7P31Lx2Hwz0EhPKvy2XCH3hXmtG9TRKJp+uz7/VBlAvSf5mIFMY5RsmDCv
         eU/4OgSiQIhAg47dRxhFLiago4CLO431lleyVKkvGkoTdUPF0bTs5NRArX5f/wD+OIXV
         9ZZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        fh=2rquvBakvFAS8wmfxE168Rde2lLNE+OptJ65kT53yHc=;
        b=VUuhOLZyrGMaDQ4RxpIjquNH/ZHftnIXWC7utn/V5vEBt5PpLsg3SMzaUSNde0gHp9
         xMvI/az1ktUOQuS3pzf5XKV54jYZXTDheJ8G9Fkpmfa/JoZ1ZMpekmTJjd4Bo5nXudEm
         Xh+a7IgX8b9k4j/TX69TAulcy1cE5Nel6nbnUBgfJnWP/Duk0neArqZT69eNPpuLhD78
         5uryMEBpBiudfPcdBR8xt5bkNtgoiulvVM5Udu2PBieugBdCsXOrf4i46iSmU3/K3hsb
         gJGxvSgbYEuE4zsT7hSoL6tCgBTGBEgChNRGDDd1YEsAwSH1XvhFkuRPOSpnlusYsB5t
         yMJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941254; x=1798546054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=ZDc02ifs3MxuqIVhyKC0/hO+jKXchueS3DYoymphoR8nyZ6Bi3F/7kE3+tP11Wbvdk
         FVd+tSsXDcBEoO1QkL5/DbKRJuW5hASVgyG7W2gZsxhVrHNg+I1eUZlm8q9h+O/f9yQh
         vLs5lwOoynYOcefKJEkyBM1/2lek9AapsGfv/Nn3OdeaaczT556bzPzwR7g55Adu/NJQ
         T2RNElWae4WYWgtNYi+X6VhDyUgLbKUCXpqZxXv2oghox330FAB+Kgdji9pm9iY0DQAS
         qju33AFSvVZRfJTFsQ5jbsCZIKQUG78btnEfR+5+O9oZ9E7guO/pWCxLUnLtgjU6YbJo
         aAvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941254; x=1798546054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=RBDZMt0mptu61lUHqLoyqBBwW5oWElHoNyegog5f7qmUFCtLrQsIkS6oB1ZJf4qKb/
         eIUUrUhdpNTZ5VorprR/XySZ9AgP5PAT4JOQa/SKegRQmfifR3W2Z1amhWwkXWwDc+7o
         Hx9od6hx0ae55gCFbAl9NpAM9x1SRKELzySFSAWtP5HVQEbq1ij2fy0CfVwG0aj93gN1
         11ryX2bbxf/9Amco8R0GQdDMC0GuZXiFu1+wWug2TRjKu8pDiNz/eGZgoEmvR5Wwe8CM
         iqZmsTcE6to00PAv9J6/MFKqVJhr9frRgdZbjXSn30b0PwAaxXRexksW/VadCNdaWEF0
         dDOw==
X-Forwarded-Encrypted: i=1; AL+hErHwPaOS0wcQQKyCAeSSXUrjXWS3TpYiEwJza3gkzRTI/Ni/zz0V/y2XuU3xIgnUqvh7XG6masIp44g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX0/sOJj/Vb8pTlyilYNgCNSI4/HBPU/mXcu5E+wNBDRvY9JWd
	w0to5DoyfFIsQkOTcfQCnzCLVLCrY3F3dpN4MIYH8+5e8KBtk9udwFzf5j6StIhpdLeZ15fV8dI
	4dZUB7zyBUGhDfIPGCNCP5X9RWCvqI3E=
X-Gm-Gg: AZFdTZd+8UxbIINyjJFm7HiJ73uKAeIB/UiJVsgt05oUn667+o5tQ5mg907HjA6y1fS
	blPJISNF9vXfiNPZ0y664Fcyconl0HxC9Rpzkp3G/J1G0SnzP3mvEPajeYHjUX4/Kdfv0FJGd7y
	YLNLv/kZncuR6Mp5ql+StIq0B9zK/xb5lBt9qbaQ7oRWbWPtaQK5EEN3yRM4Raaf/zN0EnIG9rz
	V1I/x5MeDLkrpVAGXPuGYDpAfa6xZ/g/TJpyu5FHXuIDmtrG9xR8YCaNBmARASEmCy20kI1Da2G
	9qtVvtSV+fkVYDXRW2xl8LbAucsryUD+sujLCYopKASSWhDr+8fbMY5603yY/uQttnmzhwtl5z9
	thS7xvEqouqRpJDGWK9MGlXKIiKKpfFJwMsfFg9S/QFqt2/mXB28YoRxA8WIgrwLOTTZfLJKpNl
	0pwZmmf0lGgsN5BoLa1Odn0CxZB4U7hFNIXsr9WOpdl0gpnyIU4PVDmNrjPecIbUcpzzFwvrria
	K4Xs9kB7g==
X-Received: by 2002:a5d:6f0d:0:b0:4ef:8e1d:4cec with SMTP id
 ffacd0b85a97d-4f00e1d9389mr2699166f8f.54.1797941253812; Tue, 22 Dec 2026
 04:07:33 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:07:07 +0000
X-Gm-Features: Aa3M54rnEZiTiIPeCjf434EA48NmQrUJY2PwZgibMMOFzP9JRfkR5vO4SM7fmlw
Message-ID: <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>, Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Diogo,

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CRU IP found in Renesas RZ/G3L SoC.
>
> The CRU block found on the Renesas RZ/G3L is compatible with the one foun=
d
> on the RZ/G3E.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..8ad70cceb261 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -24,6 +24,9 @@ properties:
>                - renesas,r9a07g044-cru       # RZ/G2{L,LC}
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
> +      - items:
> +          - const: renesas,r9a08g046-cru    # RZ/G3L
> +          - const: renesas,r9a09g047-cru
On the G3L there is an extra bit CRUm_ICnDTVP[420UVIS] which is not
present in G3E. This is fine as long as that is handled appropriately.

Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar


>        - const: renesas,r9a09g047-cru        # RZ/G3E
>
>    reg:
>
> --
> 2.56.1
>
>
