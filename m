Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797784809;
	b=YmY+oB6wfyyRfB5lrfGyuI0/QYSC1kWJgWR6HK2oiVxZXhV6jbAT7qmFXKS0O5ZikLu5
	 4DmjlL8Hqp65QY6ZlMi0kuT6QsBpTOFX4+cOwG1zcchUY6t2HrKp3XXHiD0yOa1egRQzW
	 kP8xQ3YsqmnPVwsvUYAV8xWZQUXFrnveRtX+oWaXjJBmbJc/mg8ZpU8yjYdTUehKmQOvz
	 o9Bco7Gp6fMkmqt/62zjtrlIivCRBx9PctRET2uCa4OibD8gKkPEBrjtg/TYuDs1br1KJ
	 2XzH3GkJ1RJ1g2grVEINmL769PDau2alwHhOFJU8nC4zeKMHJfxzou9KHFKd2TvH73w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
	b=ZoUU75ePL8eeQ8rbkh71Snlfh+3g0O9JNs9OtNInYOkjbfqNIsFrAHBoyDHBKEdWINgq
	 qfXz6uxJDKZGRLM8w3ohYhmlpzfE6kKYfUwVncfaXVyAp7/CYe/nl10YyLhBKaMxi7Bir
	 rUeMC2DHdO/4Nbmpo4EFo47FoHKhlNgGeinMnk6+Kve4Z1e0yyPluyhIjezNJ+1sNxO/5
	 vYAJMQpL8YMmULUF8lNlWOgVa2pur2eMGfLS+Zm1vSGDzEy2u3L86zthH/aeJJFkmH0xk
	 MPtbtcKXtbCdg4hNMwXgsv1ikl/2RJpc98Q8qFsVlnBHb3P0Vt5RUyI7pLQTA9rJsKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2DD606A332
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2DD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5602618c178so38007001cf.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 08:40:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797784807; cv=none;
        d=google.com; s=arc-20260327;
        b=h2J5NKBdvxig6AqyGE6hQ8urcLdSMWi23IyrAk938T9t6FG0k1YQMNPENMtT8c8m85
         fdiH4WAAiXfSZl+ffLlJQ+Xhqv3ZcuxrpdJplUQFcJeCml52Ps5R17Efb9PbjUkV2FlG
         ZRQLaP+FvGKmkM3Ii5C5TMlsYXX89y3zdO2LE+zFfgfMcqAovRunUhwNieGvFALxaHz2
         BppDNIhK7Re5Msw3RkJdqLyaHDAFe+EoIBGeNZKrbEZOGxGm/r2aW/PMZMX3fPuXn6Gd
         OeirYdAqpx1Tn3XhGEY5mV90j/4HQNWH6qzVzkcjsMh1IAWGl7fjYe/BtcLA4SHUEcTi
         pQLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        fh=ZnBtGRnkH1u022jfqULWaQQGFpwoK4qBglA+ZmFuiks=;
        b=Ou0X5NMVuxTlCAOc/j3lywzKQiz4uNiJyWz+L68ppdUAbDN+tH5/5+LBqzY4+v6ll1
         p2e7nSmV28pZaHKfaKBTTJ3BThTeU5dy6VkttitRzERaAdxX5YmFQNTd1zz0dXrXb614
         P2XYk9rS8B1yUAT/WVrE2ijatdzxqrL7FWux5k4nHAE1OMIeFBJ+biU8URXiD5X9dyjb
         DAb64wLe9sFbK1OM1O6MobWvG8UtNMoqp4n/fcZLEDZyvhqUKjROEZhg1kQZ2oqZxSTZ
         ooNgaqtSnZdL1ewmatgiCaDVR1Vz2yod/IaGEiyS6OxPZnpy7UfaGrdR9JFrFmEp9jUs
         tWbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784807; x=1798389607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=B6DxygD7imaqaSZBUimbUMIyt5ZPLSn+uJCbbUwU1RqjB/Y1lgpRrmj78PFKWo07z+
         210LVm01PgMIqsg4vOIRHnPkP3atLubpwsoLmK8Y+wsOSO7ivlCwAeSc2ZsrO70JvqZw
         jkeUYBcDZ6S7tbyJ8y7Hee9lK/HoRBSVLW5lABSocgPlUkjyhOVKRfg22kG5QY85FkNd
         wAKKRC7U4scmbnkTh5ftwEL5PNP63Mkj2KGeAaik/3dj2rxOE8NOqd/A2CVHi/wO+Rkt
         fVpAfx/dnb9iYyyV4sao88PxucXeXZxdn0SqyKoa9hXuZo/N3iw8IVWnYSggt8xy3t+E
         wTvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784807; x=1798389607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=GvKuUFkEnHQYF1HgoYIqRz8X0zDEoR1XETdYHFVImjFdWQeBtVJbAkHYbI27w1kSxr
         bCQ1a2aQ0kr9PdfzEsDsVMZr7siAKAwi5WsduJFRD2k5jSSbFsyYkw2CzZ1grE+iAB9W
         CHZiIX1OMW7oADNZzlUNDYm/D5CitOH7H+bfCSJjtqec8LIxtHM0yM97tNjjNQEY96ob
         R72H5BDbsJYcsLHYH0HDGSUwqW6rtfnc+VLJwkdMEhWIAyjCULZdI+LUYnNWNbNTOouV
         5w5/SqabfjuL6PoiLRKflzeQciyPaTIiVjf46ayqu9sr0jOsKdDWcwz16uxABrNpW4H/
         svHQ==
X-Forwarded-Encrypted: i=1; AL+hErFlk2zYWfb2lO9USxIMwJQ+oR7IlwIG18Nbph2gzJKPm5E203I+hdKOKb7BOnSGuDQXF7e7+zWju+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4cy2H6NKu+cDyziwXliKMRkbwdUzJx+CyRChfFoe2iWWPGadO
	LfkavePh/Kp3U3rxzOZupCV9kPK14QJHqMHbrhLYYV83LnfuWTUFVbg12Res3gOdkwvCkvZ6B04
	rVOzyt/RpgN2wRJwZ05O9AFBZE/JUy/0=
X-Gm-Gg: AZFdTZc50kcJZp5CdFl27II9uZW3g1+VrrPGtNIi/ebBOXpcFsK4dZN9VfzD5S1np7f
	P7Jh2qs0rVvxVwwXMU/16pBl5FGA0hsG4Xf7Z5/re7G/8MbJgEhK8RGC+alcv3NlBuPEHCjtqye
	i4MrVLt9DZD6KhptDDsaMJVuhXR1HSLKkYEe1gU1at+E2uHNm17xwcMvMV0zjQIQC6JI5WaPeEo
	Pr+taVe5O5mR4d+rWVlTX9b6do0T5Tcyb5eQW+AM1HZRUlm9drVdrpd5mznvsZ8RUTYR5Ir3PTn
	0cNwtGYk1vHWj3mfFW9/nBdgomUvFlC0c8V/+plGF6NI277UWti6Nb58p6vnuDIh/SBDxnW4naV
	ZyHIZiGbdo/j5+Uq5191X9dO3UKvuQNoNtGDtVl/b11VMX1B23L89jxuQcEcW1IhzGMhe0qTK03
	3jKI1i3lqWua0SwEUS5VWmkwvdMu1biBYLkfTe
X-Received: by 2002:a05:622a:1b92:b0:560:1f8e:14f9 with SMTP id
 d75a77b69052e-5606a62aae1mr83722761cf.44.1797784807559; Sun, 20 Dec 2026
 08:40:07 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278628@kernel.org>
In-Reply-To: <sashiko-outbox-278628@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:39:56 +0000
X-Gm-Features: Aa3M54oCUpZOoTrsG_1u1xRQDJ7eB6twL58un_jkvrFbsR3RdY7OT-z5hjWzoWA
Message-ID: <CADT+UeBHUF0yV05B_6v3meU27vWZD0TDbFoadb06Ag61BirP8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: clock: renesas,cpg-mssr fallback allOf drops clock
>   constraints
> - [Low] dt-bindings: clock: r9a07g076: CR52 macros omit requested
>   underscore
> --
>
> commit b09588b16065fa63aca8530a773f024d745824ea
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
>
> This commit adds the Renesas RZ/T2N (r9a07g076) CPG/MSSR binding, updates
> the clock constraints in renesas,cpg-mssr.yaml, and introduces the core
> clock ID header for r9a07g076.
>
> > diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.y=
aml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > index 655154534c0f1..7693bceadf3d0 100644
> > --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
>
> [ ... ]
>
> > @@ -65,16 +66,18 @@ properties:
> >
> >    clocks:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    clock-names:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >      items:
> >        enum:
> >          - extal     # All
> >          - extalr    # Most R-Car Gen3 and RZ/G2
> >          - usb_extal # Most R-Car Gen2 and RZ/G1
> > +        - sciextclk # RZ/T2N
> > +        - tck       # RZ/T2N
>
> [ ... ]
>
> > @@ -119,10 +138,21 @@ allOf:
> >        properties:
> >          reg:
> >            minItems: 2
> > +        clocks:
> > +          maxItems: 1
> >          clock-names:
> >            items:
> >              - const: extal
> > -    else:
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          not:
> > +            contains:
> > +              enum:
> > +                - renesas,r9a07g076-cpg-mssr
> > +                - renesas,r9a09g077-cpg-mssr
> > +                - renesas,r9a09g087-cpg-mssr
> > +    then:
> >        properties:
> >          reg:
> >            maxItems: 1
>
> [Severity: Low]
> Should this fallback branch also re-constrain clocks and clock-names for
> the remaining SoCs?
>
> Raising the top-level maxItems to 3 and adding sciextclk and tck means
> all other compatibles now allow three clocks and RZ/T2N-only names during
> dtbs_check, contradicting the commit message.  Setting clocks and
> clock-names maxItems to 2 here and limiting clock-names to extal, extalr,
> and usb_extal would preserve their previous constraints.

OK will add constraints for non T2H clks.

+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -156,6 +156,15 @@ allOf:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal

>
> > diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/i=
nclude/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> > new file mode 100644
> > index 0000000000000..047a40641a764
> > --- /dev/null
> > +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
>
> [ ... ]
>
> > +#define R9A07G076_CLK_CR52C0         3
> > +#define R9A07G076_CLK_CR52C1         4
>
> [Severity: Low]
> As reported by Geert Uytterhoeven on v1 [1], should these macros be named
> R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1 with an underscore to
> match Table 7.2 of the hardware manual?  Fixing the names before merge
> avoids locking in the mismatch as part of the DT binding ABI.
>
> [1] https://lore.kernel.org/r/cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fa=
stmail.com

Actually it is Cortex-R52 CPU0 clock (CR52C0CLK) and Cortex-R52 CPU1 clock
(CR52C1CLK).

Cheers,
Biju
