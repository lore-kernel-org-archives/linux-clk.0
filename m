Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322986;
	b=pPmzDGk/l9QD4QGWBF3PnstKAWh+LOmjMN3ewfC5Uarma08x+FydXcdIIrrRSAn6iV8+
	 ewfhhcjwn6/2ApSxIXNjhesC3obT4BpZ0qRVZeesCcxu+dmGCJ6lzsZHCYqglhMLsO+RA
	 l2PfxlRynpoTzwQbHTr3nZrWSgzI0wmbn3d61rShGWUxXLSeVd3KGrF1KBrbx3UhzNz10
	 ofje44MpnoW87KTzTsZs4WkvdtlzjGeWRFoDe0/uhMixihUOoz29inezYxK/AUOaQDKDa
	 sXBM+d0qGwJHJoqtuWodB0LKD3EWZ0ilsB7s4ErUPm8Gv2moIMRDdTrBQoDzSrNKQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
	b=ppHdNe4MTdnEQNEZG7Ql4PS1A3zkWmd4nBhrgjunolabj+v8mg4ihuB4lLXS0eZbeHnI
	 r3cC4C+XC7wEtlkuMxAit3V5g7Nx7OPUA6YwanHVJK2GtZDju69n0G7tlgUkN7Db6UTRY
	 8B3a3Unqd9NNYsK30WcPDjjCEX8WvbKgmuraDwnCzL9exO4/ejbTzxK2Fueye+4nnxOwv
	 SZC4AbuSTsdxWj2ILmIyvdRD6H96hD5cqo9eYMhxtLkxGaM8ehA0dAUHeQGfC5JP/HD07
	 wty9NWPRcMRuQmzHDS6ezvGZcpE2pm08rNUW/XKk8wkpvI/35rl91cdAJwEU4CZ5t1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jcQNfE+8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA00606A332
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 18:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA00606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jcQNfE+8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso542425e9.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 10:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322984; x=1796927784; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
        b=jcQNfE+85E98fSq8cER6Oh7Z7T1wJa6wqxQ5XeXVsjgpNc12GANW7Mb6pktnUpdIcc
         ohsKrwO5wLUy4+3993jr+p/Qq6pe+8/Ghmukhpm9/TNOZ9gvvAcwr0uI7utyX65Jfwuj
         J73KOjnCplgJ165Gq3QXCY2QxTNy5m+/foJL77aGykPhk9vELJ8vureo/B929NdH1Cfb
         5Bzhuw7AIaeJgBfdZlD81LbfI2IKe2Qo6vBsk6JUsq/nHtMADw6IewuptJ+Ixlr5z2Jv
         UpMUlDp/0/KSJtGde9Pvs7Ng0vEGDa3QC0kiSm8CfMonwSg8FdJ452ZlZueYiufNbRYG
         BM4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322984; x=1796927784;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cfjAx3Twi/0tjDBAnQRpEOj1UpoJetk8TOdDfxHTHf0=;
        b=1eSjKSn1VzQbkZIDdOwikRax9djFqn1nrtHa4QRo+T67hNc3gZEO9kGKFgrq3ZtcB6
         bI8fcxOGYE+cHob7HETHhend6OdBvCionLWgqAf5U6/pTLmhs3nQ1kQnGP4xHx2JrfMg
         9Bbl4ThVMiDTokeEtDSO6zJ9NbaTfFAM/LfhckDx4R2/fk5Cnwn4qYZQdrHwmIO8+XcQ
         7akoHLNQpcbyjg65F/XbC3jPDVpIPE3G0a/7d0BVvkwsFljCBelGAwILQvH8co3iMo1d
         GFlZo/gjGq0cAlthdMmbPOJl8dIgFdfqs+jXDEbNYn/JmIYcofxnijPPW30+AGCg3OgS
         YQ8A==
X-Forwarded-Encrypted: i=1; AL+hErFOkVuSvZuMBb0I4/nr4SNbxu3PXns3lhCUnrjCiawvd+V71h2tAawcEWXXwpKOhKanDgoAvlQFX4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dXsSJls0mkHlRrl8vi0LTTJEw+id4cDPFEaqoIx5yoVd2vE5r
	u2UkGCPnuH0dg0p+OobOzfpBt2WhFBMIcj0NQ4xswhg7uigaVsh+QiuQT5raSKQ0L8A=
X-Gm-Gg: AZFdTZc4xhnP5W8Ou/88OdZ70r0pOI2UKs0GhGxklHB1OD6pVVqPN5cNOLvZTEn3DSk
	GeibKz+U6oHCGdzqJMJSeasrd9ymlmS9mppyrAGBLBUflBFYqM1XkxapaHmmqJM9S1MNAtcg8qS
	94HG4y7SdTpAkg6oSNmGiy6tipqyRyaw+MuUqRRqox8D1YAvM6r+2Fi/8DiEPFpRN68w528+J86
	18+5K6AHWZNyrvatauTswoOPLFQ61zMapdVyKnoDnB7s4+YUDizgXtka8ttGuAY9OAvSliiEQ3g
	hKpNDpTwbSAj8rNz2+5V71M06NTWR7DIz9Pn0FkIZjstMP0j3L4b6mhtK0/CcAMKA82xq8pa/BU
	ZhucK9ygZnpufFwB59A1zPz8sySdO97NyGJugmFAXjskjGvaesqiuOMbUEPLqd9xlvY/J3bBPAT
	dSCtUqnfAF9PV5q4fn7keE6xlG5ERwTs4jr7ztHG4RV/cBa0VmDn0GQlezCKp1hYc5FZr6cW9Vw
	puApz1uJ/RpOEuvZIDVMYQDDY7wB349VPkd5pNe9w5GIaj2LBV8x749x1uTLiQrYxhhO8zHzQ0/
	aOImwrftslb9wybjoLCr8CIB0UzwOLXTn3lVh9iuW6WCD9kg
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr951648215e9.24.1796322984547;
        Thu, 03 Dec 2026 10:36:24 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm104178245e9.14.2026.12.03.10.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:36:24 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de, 
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
 <179631451873.3767986.6611381674974548207.b4-reply@b4>
 <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
Date: Thu, 03 Dec 2026 19:36:22 +0100
Message-Id: <179632298296.3916230.15362587284010091131.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1156; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ylRiWRrgmj4b2QWk89c6aA2Kae0kOy706/nZWeIAyuk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC25abJa1wPqCnfukIB9ObW7svLPILWrvn6+S2d09m7
 S01/6rxs6OUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQATCZnEyLBQZM5G6ykOr7sa
 LzAuYvhlxSUztUa43Vij9kD/U+HESYEM/x1qpgeVnvn53d7pb9bksqBFbOIGv/4vOvJY6R1rGcv
 5LEYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 10:29 -0600, Alex Elder wrote:
> On 12/3/26 10:15 AM, Jerome Brunet wrote:
> >> In response to patch 3 in that series, you asked:
> >>
> >>     Could you explain why clock PCIe and I2C that where critical
> >>     in the previous version have been left out ? they are not critical
> >>     anymore ?
> > That question was about clocks. I honestly have no idea what a critical
> > reset might be. I can only tell that providing an ID just to error out
> > on it is odd.
> > 
> >> I explained (as I did above) that I omitted unused clocks, but agreed
> >> to add these back again based on your comment.
> >>
> > The ID I commented on above is not a clock
> 
> OK.  So certainly on the resets, I will simply not
> define the PCIE and I2C reset IDs, which means they
> cannot ever get asserted.
> 
> On the clocks, I think I'd like to omit their definition
> as well, rather than mark them CLK_IS_CRITICAL.  But
> you suggested indicating they were critical might be
> better.
> 
> Either way is fine with me, but omitting them ends up
> being simpler.  Which do you prefer?
> 

Declare them critical

-- 
Jerome

