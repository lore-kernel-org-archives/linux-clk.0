Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658880;
	b=3UUxyIWCFi0s6ey9L27tRk60KGRttRjyDKd1p4EEbjDfx4E++ph0opHhdJtPjDjOZa85
	 bgMrdpM3tye5o3M/P/PZXx9n8maGS68F1NPjb4bkqZMWvUSGdPn3INBjoituE85fFcxuH
	 /NJ+7mR4BGO65m78ECJ7FyLHj8e38RRflXGMMYIi9oEnKPAeDX645Ctc3qNmkFbxsVGMi
	 dh3RdVe23rXtdusQwBKmAp2Tvj34+I6ZAWLmLDNdNGq2WfPpbDigHdXWwodSpE9zbNr/G
	 kDJXlVny8cIVb7Q/bln7LxYE/35T1FNnBSgpv2PVT9zbfaRbHY83my9Fx6i3WZuKPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
	b=fnn+VR8dCTRZ+WSuPu35gyJ7Kh8mUk+rsKKQ/Kf0HB9/+9V0yYh9DTnjPnpN8e/71DpS
	 UwBTXzc3qU0HjMgosy2r9LsSOTUgT7ShznjlCt7lJFLFKr6AsKh1E1+UkJ14IzAdUkSr+
	 1fqcu8Ui+D602bFfCQS54/Mf7DicC2brtQHKEVDTtu036JoSxvJwR02r/5E+E7350yQ7y
	 TeSzL6XhtDXjZUUZx1NPbPNos6wvOB7Z9vQSEZ7+SvY9N2beXySM2GrNoylRM/59By0vp
	 ByhkEWGikRxMIQRF5iCUfCAv5sK0W+Ga0ja/ob9tk15RweTOiTOtWQPcqv4ZNxmvZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pWkxkCF3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AFB606A685
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 19:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9AFB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pWkxkCF3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3650960f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 11:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658878; x=1799263678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=pWkxkCF3iJOXXaOa7OwttdAsq2ycQKs7ErSUK2UhajpW2lJhBr4UpfxHmUxIkBXA0T
         /XqiP34QNOD8pf2TyF3LGDkQtS4TqwFoaCRlEmsFL6NwsMtLETJjaVuw2+4obOHai2tF
         RSkBzVr6QYoJ8n62+VXlKovNUKS689UFuV1VQXkyQZW23gakB0j02wZziSFl5gnRDQ71
         aLSl+owME+BSvwURAC8YbTVN6kI09Li97d9va+EWmsn1A9cwxeySOGPXRWWYyMACVnYm
         5m1Y0RWuQSHjTA0auq6edRFDv4Q6D2QTIGiP67oq3BH8dHrJRcZqQCEtXCC6IhBQ1ho2
         rHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658878; x=1799263678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=OMepLi95lNz3DBn+c4g99vZjstyODntqlrktnurn8sgPrK3jUs0x0HkoVGLvXrx0Pj
         B1uvCMJJ2+c64J75iiPX3HQKX9mp028Q4DuQE9c9e7Cs3BAJ+g51dFafgPVp1jPinuPv
         ahzq9WWAOmg4Zr/fSnJvM33GTQ2ANKCDhjw40uTf46fybpwtUcCp7IqQPJ3TJy20cK69
         XLFwOHvGnjaSiEFgXYrn3+YDI8oi+h8GR4TW2beY0skawckT2tw5vktJAIb55buO6tIZ
         k53GTrFeH633UVTdx7bJ3ywfLfpI33MquK1O9cjZ+yJ7VAvG0tfnTU/xhjkRKBIYF67O
         9JRA==
X-Forwarded-Encrypted: i=1; AL+hErF+AdIfLahQfnmd67cukfcN1EflcoB9szzMlBs156cCESHLJMlTcjNOTmVdPxlmnk+njmPJzuIPetc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4ultb8bHPN3gMAL2ceeXuJpD1PypZCUkaTQnqS2FjopUHbiI2
	uQHkU7AhAl30pZwHP8VLpDtjsiBo8Yg8/3LeDTQDcfKKKiFzpId09WWZNbVokhVRMVc=
X-Gm-Gg: AZFdTZfpVs+DlV7f2tNiMaRstAS9AkTk1yefNW/RyH7JwfQkNaewdDoH/XVzvTR6xnK
	6t2zyJ/fhvqyDKErTL03gAgE72RtL5wFzuyQeMfvR2+ss1na7UQvcn/OGiQ26jz6wQgqxuicvet
	AM3luBAJeaduHwfyU7ujlGYLJzNT7O6tZkFB2lCGFHz7S8t3CMHRX9Ik7azCwbw317tyMEGUI+W
	5SV3vZMmVZffAyR66mTqrIdYfM3gCtS0EgJjwqOxH8ZCEpt8iRUHNIc5xHhqnmb89JkGjXU9NDk
	mVIBknbJ+k3NbEO2CtX/wwntJRw3Uawlw4Uw7iUFLBT0YtjYOOexL6y8wri5WJRePIhosnkKmzq
	Cr6hFTM5jnajK5fYMjFMyt6FaLzlgSPMaLFAQvZZdKKeTq5guRAZ4KIwluzlEKO4hX0w/O1WhUe
	xf48XCWOKIYmuTtfxHF4S1cIin6ll0ec5E2InINL/ZCNn1kCvOJctaIuwfC24b9TD8FnGKVeXSC
	NQ12qeCZ4o1YE3gektRlhrfhf7CKvtk4YVuiCjFa9iGX/L6K7EsBNMHN3aH9b9DdzI0ISjO2S2A
	w6RZkPdM8s22PbMJBRAtYfy58rs9wYZhbczrzvsmTKanddFa4KAi44PC+SvkFso7xJybBd7/Xkb
	LENqW/k7pacLKRiPd
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr42982687f8f.24.1798658878276;
        Wed, 30 Dec 2026 11:27:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm20912066f8f.0.2026.12.30.11.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:27:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <875wwi4v6t.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <875wwi4v6t.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:27:56 +0100
Message-ID: <1ja4lmsh4z.fsf@starbuckisacylon.baylibre.com>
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
Content-Transfer-Encoding: quoted-printable

On Thu 24 Dec 2026 at 15:20, Miquel Raynal <miquel.raynal@bootlin.com> wrot=
e:

> On 18/12/2026 at 20:05:09 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:
>
>> clk_change_rate() has its own copy of the parent switch sequence of
>> __clk_set_parent(). This copy has no error handling. If the hardware
>> refuses the switch, the framework continues as if the clock has the new
>> parent.
>>
>> Use __clk_set_parent() in clk_change_rate(). When the clock has
>> set_rate_and_parent(), __clk_set_parent() can now program the rate
>> together with the parent.
>>
>> If the hardware refuses the switch, the clock tree now keeps the old
>> parent, as the hardware does. clk_change_rate() still does not report
>> the error.
>>
>> Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>
> Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> I don't know if you intend to prevent these fixes to be backported or
> not? If that's the case I would recommend to explicitly tell it with a
>  Cc: stable-no-autosel tag (I don't remember the exact line for
>  that). If you however do intend to see them backported, an explicit tag
>  might be relevant.

Good point. I don't intend to have this one backported, nor most of the
others. They are behavior changes for things that does not seem to have
bothered too many people so far.=20

>
> Cheers,
> Miqu=C3=A8l
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
