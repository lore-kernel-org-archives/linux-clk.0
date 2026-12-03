Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291691;
	b=PzLpJ9enYLbTpdZlxKCkBKxjKW2KuMdGSiQcr7vVUqikNchf/uYv7ydnWAL881MH/3yS
	 QffMCOPOHj9/Sl9O6w5AeXrsd47cPmXt2DqW2wbbOxI9POHJIi6sYBg2WatrSxYKZeZCi
	 NwQctYoTFcATSjs6IYBC/LWNguDULIWqQoYSy5g7tvOVL8NVd8Gdx2/4MVPowcsAwJ1Qw
	 KChzceV9vVN8QA/w8NouD6WG27WYEAkRNM8rH0bbrJhKlnoTBvmsLxAYmvuV6ffN1g2Oh
	 0+kdGu60l2bOBCS7fQsGbHj0nySva1nSBX+AX6XxRQcnK/XUgaWid5ecnGGCwF8U+Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
	b=WtV1e+5zzRIbXnA+XcFwA5tqth+rpp9i6TTUMmAPYzv5L7f1y7EIf4hSAXV73KheHlo/
	 H+R9aULTrFhgqjmiKGw5hzRk78K1bVV7PPevlA/KWQ2yH/4AXaKtYzIHJrVBkOcp8clpy
	 hFbw+K8ZOl0DazOLo9Xd4wCVqqM1PWhXoEamqIuDO4w1jeck9xIFbpENZihe4qTaln7U3
	 ChFnVM8Et+8kIESTHxftdPk7pVVX8sdUwXyvnsLqgeSBz/PLblngYha5NfUxJj02Zoymr
	 eAhV5Q+yat+bkjx5P4axvOE7anSltmxYM+rWTRTIqTuJ0W4bXM8SsWdMahyVqxTJi0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi+RdH4t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBF8606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 09:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi+RdH4t
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5118deebcfso2128816466b.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 01:54:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291689; cv=none;
        d=google.com; s=arc-20260327;
        b=SFXIniumBkUZve7laQjtmh5IOxExiJy0g+869yvdbA9O9dOQqsB6+fsoPjIbyrSte4
         OjzHt9HwkEc3zgPO9wI1CvnNkPIt8A3BzzT0DaH7mH/k57/35dg+Y7mpYXXMF3BOB/tB
         j88V5wBdDagB/+aV3X6m7jfMFZiQ5L1rwiCWe4hSI1tktuaW8cbg1YBwBWVhK26y0kYD
         LuafGy8aB/aT0zfaHZALRcpqpmwGFILtDIXeyN/n/DaxZJWB67QZqUsQw2SxfZpMSPWB
         PgQfEY+lgM00uId0MImH0ocTLuJTwd+UIMv/8oNrOe8WPl10OT3wTUG25mmGXKNgJ37I
         Bv0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        fh=YBnNbBz8VVOmSApgp8SJYOZOtg724WlGcqh1QspaUsA=;
        b=lskGVY1A6yXPs3uNh8oLPJx+p3rfy6SLKIOQRzOUvTbAWIQwPE1iPLG9toy7nQTY1+
         TZ+ZQl304ZTCaVhijfelxrCbAM6dGMriteQ2BO3DlGkc2YRTB0giAAj/jsAxbG9IVivU
         WSMl4/WO4KTB2Ogk+m7dRY6GMc2pHhmJZ1VwViJKbeVuwdPQuEQse7dSMjXii0RuiY2O
         gzAODDaU2at+z+uhV2s2l9FzQTse47Kc5g1AceOhrMSB+G7AwhJgRnxwENGHe+6nW/m8
         DTGlwx9E+bgguEaBJPKaPcsY3RIecoUdaMUxAu6uJecknL2Df+WjaZmjyBdLsqyWsbru
         0Z1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291689; x=1796896489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        b=mi+RdH4thEdFnWKRPVGRxZwi2j4qMbTMr0q8RkTdQu8D15QhdEXurJsXKxKtGutpEg
         c9qjmG+W1feNE7Lqy++pNDKmW5kZrWt6TWnXkyStKgKsJkuwseHiFn+WeSA/tFwWTQmJ
         uHhIURANPEHTV7uVPdVHCZ6/0nOJWqraH9001mEkDw5S+fztarVUIU1PkhVadCTSyrfP
         Zp8tiXO0C4kuPfdSbA1Zf0x0/K1grZedHLdngPCI23YNKNk702Cet3QyPVyJadTgCdy1
         hDOSZaE1EqLA/EtrFVYGOnJ+8uSqFDrFuAqXMZLzyiSpHQOocM5y9qOpG1JbRF1eMa33
         7J1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291689; x=1796896489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        b=JcGaMg2TKa9V6GuPuRwD2Fi2oTsLBFDdZGFPty+ckaiDMP+UJY6LltvgJfbp65qShi
         QJIcLkP1tESJOybCPGeoif97uGCpKci+CrqdkK1Ru5P1mm6eNgFpbLa5WjrvgqDrGJyx
         uhqUsF5xyupbQGAorZxMdaYD6ZcWK+OuqTcU24umPWW4D9VgGKA8YQ9olBq/p2nY4Cbk
         5+EX1V7MTyt/m/PSSDWfi8qhdfQNDeoBWq1bRA0rTaAyQdLv4+fn8RAg3q8IQKf2YfWR
         chrH17KYZM7aZT8y88XcsCx/SozeF64IcdYejHGHikMSaaqFnbKM0bbmY9M+tk52NF9V
         xMXA==
X-Forwarded-Encrypted: i=1; AL+hErHowtLwiAqDx7en1IGgSxhaOQnBoHkgLDHWl66NETRDnZXPK8EK5jEFrBEbVJbpudhK9OnwUs9/S8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YYwlVAlhUg6Ls26TGjZS/62Ws/vLv2+/xzjYLuoa2F3rlGr0u
	YMAFN2R6mCXVKqTiaIimfT40M1sKh2hzHQEjHQfrRLzdrgcm3A85HmLtaLJihuFO16Ged/h9GZF
	VuVKHagebog3xbP1pkLf6bTctJrnOPAVLEnjg
X-Gm-Gg: AZFdTZeg/fLwMyU8/r4D640GfY74rWOA+Q0mJsiXlFNqhWqKBtZtsMjBvEgSKVfvzcQ
	/ijbHA6InEwHTWr2/qJShRdgtZgOFjDQLG3j3pPHI+dgIU2icXRaDw5k4QZFUTyZPZHr0n7Y8/M
	09texDogdxZRvr8TxS6RoYKoDV/4qc1OK51Rc0qB8gnZnZTUIs7N0Mgh6LIcZu5FOTKnkxldGiT
	BkGYq+D+kUYBXPo5MZx6itbMU/LfZlNywzTq+hSKZVZXjWiBvnghW7sayBxKIm5YFSNXRIJ4x/g
	mCqtW0oZliQdaf5T9jT10SeZifdJ/kJytCyAr2dS03gpROj1sZVLfiYfRQ1DROi/paytkwqgrqY
	bezPMNq2HEVdrspfzJefV/5sm8IwJS+B0l3RiSeB5b7IhOKFgTEzxdlYjrA8=
X-Received: by 2002:a17:906:7d4d:b0:c40:80eb:c54e with SMTP id
 a640c23a62f3a-c513a47e0c1mr2731358266b.4.1796291688966; Thu, 03 Dec 2026
 01:54:48 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4> <20261130214633.4152707-1-william@wkennington.com>
In-Reply-To: <20261130214633.4152707-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Thu, 3 Dec 2026 11:54:37 +0200
X-Gm-Features: Aa3M54oyadDObp8UqO7d8IR_a2c3WQy_Z-iT7XkEm79T6vYGl27M4dABH8XUUlk
Message-ID: <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
To: "William A. Kennington III" <william@wkennington.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jerome and William.


On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
<william@wkennington.com> wrote:
>
> On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> > You are explaining what you are doing, not really why you are doing it.
> > You've got a boot firmware that gives an initial state. This is fairly
> > usual and we don't lock all the clock controllers down based ont that.
> >
> > Why should the kernel be unable to to touch these clocks now ?
>
> My bad, we have been carrying this a while and when I first glanced at it
> I thought it would be a good idea to just send as-is. You are right, I
> don't see a good reason to keep it.
>
> Unless Tomer knows of a hardware constraint I missed, let's drop this
> patch. Thanks for the review.
>
> William

This is a platform design decision, not a hardware limitation.
On NPCM7xx, BootBlock is intended to own clock configuration,
including the SPI clocks that feed the FIU.
BootBlock selects rates that meet the board and flash requirements,
and Linux reads and uses those rates without reprogramming the
dividers.

Thanks,

Tomer
