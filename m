Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797119235;
	b=BWeJZ4uU4ce5PO6HYUDycIVFSI6Cvo07S/WIyFedRs+BzceE5lvt59QyFsKND+dumrUp
	 ud6yyaqRP9ihtK4I7ilsljbc9bqi/MAJeMkQFsacyhn/8GJRA+nfJFgSpIKrvnS2+GnCL
	 pITF9L/jBLgxbLjcQVphl7KYfmOhOxykXLaeJH57VNuDdg8Vj+iefCX9tuoJGzb8nL4Uv
	 HhcLDV6bn6qwWU8zHYQHHlL7OG0n4XFXCNGqy1ie7H2bOZvQ9LLsyA/XKNZ9fHaNh7d7y
	 HLn6F7h7UybNdCUGeh9y5JhH9azJQ/OuKRtLMn71kms4daYMcrmoOO7Y6hOgedOOdNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
	b=a9ievlr+wZX6mt74vdn+Ef76v2dgKdc8MpyVdwdTWQ6b0zS5CuFFdpXwO2OXJi/aF348
	 9FALvrSg2NHKPlPmXBZhYKeV1r//3PNolvGs++w8/5mgwS/gj1r6ANA6AFNGaReGz9tBi
	 aIDTDESZlr8QgK9F97imAD84MNZGkoZHFAR0b34mg2xdIKe0eOPuKn9Xzpx8eB3+po21v
	 jlufQ+aQ6D1bE1FrX3o33ZOVGKE3brTW16CbcRuQbBMyvmCvNVrPV+Q3i0LN/KC7bcZbZ
	 hT0EKQKuCyNp9EvL5Ul3YONqmTv+Wk0i40lj4sGrtzVHzWdIaH+Trk+HwP4EEWYXy4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=SSS5Rwy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3C5606A31D
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 23:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=SSS5Rwy6
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b595601695so19210767b3.3
        for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 15:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797119234; cv=none;
        d=google.com; s=arc-20260327;
        b=skfaVKnb5jQvtWpyDU7plWFOLIF1YpyC0u+IsakBhjJsaF7FHGJx6n4dwrHdJxORB8
         6ZSw/Z1pNL1Vy8SjwMIol+MC5aM5Ml35dNm+qDgDuUsreTO9AWFuj3RvHvc9dLitSTVY
         s2/k6ixmscme/ehXG1bHBFU0hSUz7885WjsEIC+Ca342Xj8w/gLsqXR90I9HTlhpHB4p
         O5W+a/xSOyIkWf+IkK+rUCnpwo27lJ9/+bRpmblzq9i8RxwTY0zfl3qsv/F1Qr2bCHC5
         og37WP5OVLyts7z+yqkMZrBilIg1MCZ8L79NFpfAeDw6tEtaJi9I/3i4DfYK4DwE7tg/
         RPEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        fh=D+T6ISAgGF82JrrN8zDFgodC8lNs4kHZZ7dibUPkfAg=;
        b=jD67ebFGDMpBXMZh5/HKjN+dmaFmMajU/1GVcFVP8XS/reUWaaOeT0mAHrAGDl1dFB
         /W/6nQkmtU43UatySq5WDy/V7AwqyBuQ0jW8SXNlaEtfQMJsyDSd+ukwW6jk2EWTCWMc
         EgrUcigPh0QnzpgZjjgm0uEjfRfQqEoHAXM4UvrJWfXEAaz2pC4c3dDJ+CWVe0XVDGah
         tTvjUl9XQ0EsCcrUnMFU/TMVECDorYylAPGm2nEjJQZ5mz5LUztzJ6h/DicDpbEBJMW+
         vEmeDdd+qbI0v+TQf5+r8HPoOOxi/Up85WG5Uvid4XdYZ7rNhkoiyN2V7jm+6lsDc1Uo
         /z8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797119234; x=1797724034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=SSS5Rwy6q+0p111VUakvGpNcceiNecdabs1I4oPgb4h9aXAbUqhK151bXGXcrIDQd/
         d4ipq83eTtfa9yWfiS4TCQdE+PG0pTIiud9WjKF98ZRexGbbkR2cfPzxdfWPKsWJm7Js
         YUadWp9dEQ4dNWMdF1GXIeQmL9wsRH36aLznl9EuCoeGqB8plaiXZpn3OoRODLeI9D5+
         uWJ0MgWkjjlBDQ/Mh56cup94YjfAGA/jnHdp8db45aFr1MGMyicvxx0NqGf26/ARw6XP
         onVM9azT5W3Zc6WYVWQ1YAaP4s/HxpEAiFgJ98VvHRuNJ9Onqmw7rU4hOU48u4UxFE9G
         E2Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119234; x=1797724034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=1lE0y7hjJ3yJOwQR+Gvgaw3BVd4k5jYsMIAzUuVC/KBgdGbRjVpn37/7vNOm2os72B
         GcXSZix3+OO6nRUEgwZXBl4jNNgO6q/8fjQRFI6pAEhCeEYc0FeshOyUOJRKSprjdAEQ
         3xMvD7SyYP8w6ewEXkpEmw8Bvj0QifSK0I7A9kfQL109xh7CytV3kGgVATgeZab/Dz3n
         Fu6BzvQS32YQzvwxG5fdgwEWQUZsDAN0IVCd+Ces3ZyNrx9TV1Dmx9AY+umpFyOFonIg
         3niBxwIpGZpkWm7gA29b7rBU4hojdU9lSeyQSsdBfLKT+f4bprFXiXtpmja3MbPqBTCP
         VZ/A==
X-Forwarded-Encrypted: i=1; AL+hErEqE7b9oeZyVr+VcQ+dxh9MbQe3dAbMuhIAMmsDU6wMg3HInh2YYNQcHSRte36+9uO/lL+OOzYmkn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoI4xDC7kaIm50yRTM2FnDC6e1nRAf9K/adGMrPXgH6Egbci5r
	XOUZNW6ervYG3xpjbYfrB2gWX3TkRxEwzR7kAey3iW6DNQK90rqfOmGPoB+vJ4rTtBaVSyMAlWD
	WU2Hf90wW6wMO9e/2DPJJuMJEnmaWVMYPyHIn
X-Gm-Gg: AZFdTZfwm96UHyJqVRkU2cfdXGx23mTKrpl/qXruUTl9rMuZWMnQUn5LxocE3GPrXoX
	NQWMduHvCPmid9MHHykYt/SXoCExa40X6f0A8J51kE/VMKIHqAWch81f2k9yOkhgwti5qM0CglQ
	B/zKC6QYlrgdYUVTgyAtQ3OcV0Bi9/ClAFo/zdLl6g6g0DQjbrIrL56D9IAmrWINXS7FGGT+XXn
	dPsS5WKsUp/4ojsUzFSluUjhvScQMAopm04tZjYYdIgpLc2QFOfWTTRl2/XrJamgpsFRKs2UTcO
	VA8dT9/AtqqW0uxl9Xd40aBJgjRmFvWp253dp9gqkPK56gBG3lDr5RlbZxEJtAWH0pSI3aUwcoq
	KRlMsjL6HRzOaF0Ssh9d4mdkQxvj84+RsV2uYnLglpqHF0T4dTL1dH6D2OMOHB5f/HG013A==
X-Received: by 2002:a05:690c:6893:b0:8b7:6073:2114 with SMTP id
 00721157ae682-8b7775757acmr6327797b3.28.1797119234508; Sat, 12 Dec 2026
 15:47:14 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:47:03 +0100
X-Gm-Features: Aa3M54r1LOfe753yBKdWQiUmQQdxNv9da-5e1E7E56udmu9KyNji_Usywq7hn-c
Message-ID: <CAFBinCCFR5PFMz2jGqFQ9y_Ca_i2twbDfHaq1sPbGyysPjQ8aw@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display: amlogic,meson-vpu:
 add clocks and clock-names
To: linux-kernel-dev@aliel.fr
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Kevin Hilman <khilman@baylibre.com>, Jian Hu <jian.hu@amlogic.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ronald,

I'm happy to see this!

On Sat, Dec 12, 2026 at 9:45=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> The VPU driver currently programs the video clock tree (HDMI PLL,
> vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
> through raw HHI register accesses. Converting it to the common clock
> framework requires the VPU node to reference the clocks it configures.
>
> Add the "clocks" and "clock-names" properties describing the 25 clocks
> the driver selects, reparents and gates depending on the output (CVBS
> or HDMI) and the video mode, and make them required since the hardware
> always has them.
>
> The driver keeps looking the clocks up directly in the clock controller
> node when the properties are absent, so older DTs keep working.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/display/amlogic,meson-vpu.yaml        | 49 ++++++++++++++++=
++++++
>  1 file changed, 49 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.=
yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> index 3ae45db85ea7..98f955b2a9dc 100644
> --- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> +++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> @@ -74,6 +74,37 @@ properties:
>        - const: vpu
>        - const: hhi
>
> +  clocks:
> +    maxItems: 25
> +
> +  clock-names:
> +    items:
> +      - const: vclk_sel
> +      - const: vclk_div
> +      - const: vclk_div1
> +      - const: vclk_div2
> +      - const: vclk_div4
> +      - const: vclk_div6
> +      - const: vclk_div12
> +      - const: vclk2_sel
> +      - const: vclk2_div
> +      - const: vclk2_div1
> +      - const: cts_enci_sel
> +      - const: cts_encp_sel
> +      - const: cts_vdac_sel
> +      - const: hdmi_tx_sel
> +      - const: cts_enci
> +      - const: cts_encp
> +      - const: cts_vdac
> +      - const: hdmi_tx
> +      - const: hdmi_pll_dco
> +      - const: hdmi_pll_od
> +      - const: hdmi_pll_od2
> +      - const: hdmi_pll
> +      - const: vid_pll
> +      - const: vid_pll_sel
> +      - const: vid_pll_div
Can you please include CLKID_VPU_INTR in the next revision?
This is HHI_GCLK_MPEG2 bit 25 which is still poked by
drivers/gpu/drm/meson/meson_venc.c
It seems to gate the vsync clock. IIRC with that clock disabled the
vsync IRQ never arrives.
