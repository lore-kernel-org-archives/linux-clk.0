Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798084027;
	b=CbC8NBNNt3jr/jyXWKFXx1A81w0i2MKQyymMPR9xU7fpZ9QQy2cX9Q2W+F0gtNoNRxgb
	 Yz74fRtQhQOBXkbjIqPE1gFjqyRYADr9B+umWCq/+wIYlUwSo1lPLPbWj7I8ZuHzOtKd3
	 uQRj/ynyh7aDy3JZg65tbBT3UXVpwYMR7SERmAXW5EJNKxMC/S4DX5bw51jlGoVA0A3D+
	 zJukhb3xgls2yNZvqKm20ldU5hxRHTCvfPxLeEBy0AN4KumICsj1DBUKidIVwig9bX8w3
	 Wb8JeCrobHK9XfaH501TtGwNKxgu3RFUkUG0Kza5c9TNFEBD3HFaFvqK21q0heOylFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
	b=albaZAm6M4d0ufKhhPVlUHQXkEvvg+vY40524AooF0QDPb/14kbpvih/OQlg+dghdhDS
	 1utosSAFwJTdTZEmoQiX9iyV4OcKYvjGWCOH7gCIVz59HMjvej6Pl8VY1oz2pQZ70dB6Z
	 obYZzspJcLVQHQa8FxhuMqKFFqzDi9AXDfKQMxSHMcOlawp4VGCyjgo/vV1ilurQLays/
	 n2X3o8YEKayizLhxG8yr9WQU0VOTeYC7xVJX2DXfH7miTSJG60Rs0BoyVJXFqhQLu1bxP
	 aktJseEGQzcVR0SyFkOIZu5tXLR6BkotRt1/C4nTes/3mK4czU5YfmWlIByh95dzFPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCOOWBw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96008606A336
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96008606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCOOWBw5
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67e67cae1faso263892d50.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798084025; cv=none;
        d=google.com; s=arc-20260327;
        b=rYN8wKR7O/YhZ3e+YfzQ5IVjyK+r6Vg6MX02s0ALgYK/Q9Od47vf0HVzF+LAgm35g3
         nGvhddVYG/ZGgJYNGX99rl47Ad7CPB4aT95BNtWsoNDpYcESWjV/WSOPebDXf+N/oB9x
         bo/jMolrcqohjw/a+zmK9gc6dwfS1qCoP0U+1g0OMX1ga6cjaFEBIFewzgNUCGs7ICjO
         2xvq3yWR4SAsbEklLm/qWOr6g2PCAO5Qa9e7pdmFtKXQEy5RlA5s/8L5VgDsxJLjyvLE
         QduqmtowEMKW3jPFr/Q9BE7RBM+SW3z8OGz1NBRkuVd+wNfIzR30VB8MY1c9VIbvXiD7
         8LFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        fh=4FY7fyj/91Bd8hGkumoOIOUwr1QcF2LbUibVDkBUy8k=;
        b=rCd5YpbR6OMuDdxykrigYnbTJFfilySIQ4kkboxNxvRuTgbSVSOxAXLWHg9n3prhnh
         yglU6tNlqikA+kb7lGpTYQ7rzh80gBAdYVecvhVKtyVX/I5gNBFrD/V9ik/WsJo9EFVa
         NVqvC89ZOqQoRJyEHcfbbZcFFN0fhUneLpZiXZp0zzEp53xrTxpszlEPVJFoX0oqVMNY
         ryBaJhuJQSlgLKfsJKnHoPuVNk2YDcLU/NHkiKVqLH1g12KKMNMV6hdhNOcUBYCSDfUD
         QZnm9s/Ze5ejT28Pvxhunm1O1KMOq+Iv9f3/rOUYuLiwKffhEHZiaMe4GRikeKk/Crwo
         GaUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1798084025; x=1798688825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=jCOOWBw54gZsM7pquCc6GUS9tBnjNr0vuBtynJN5EzXa9CG/CWpzsI1+s3wL4oVgwQ
         4WrQGqMB8/X7HUl9ieh1V5JkrVj6JTaFWC/mmQQ//Ml/IPGvSkQ8apemq5Ii53+RbTAC
         IkvfpQavfDsHdEOZDZWtb1HYMci3TeRlMLwzlfyVFzbJsMl7Lzk9/vK8U5efLl5kBYUA
         NXIe2wncmHcHg1dR9mwGLgNPsYtcoC+dFzaODTAApttRoUSxIP37er2rtGFOJpyy9i79
         2Gznbf3pDVA7FGLlyFviT+duma35oxnWMOzYWG45VxVN6W+RF3Xkwt++jZeIyC+w09Yg
         gyDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084025; x=1798688825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=tPDd6ZSCNb6zfk1VLCuZWS5UfZNQpEfv8qiu7ac8OYk02nyyokipWyi2G/H0wJ4Dzu
         3Eje27UujOZRhwJWKmGhDBIxKKney8rb1eJ/BDgIKHJ7/vZqeHphyw0Sch7uZjThvQTu
         E1sHvlTqbiymdQ9VXbDtgtbta+KIqg7TEmpowUJH+IFJ/QUloctnh4MkwL/G6aRmOVw6
         6mg90gY6JO7TpocgesNzJgwYIhMCHUXki4cmllLpwPwVjV6PIimCScCzQhhIP3R+6dUO
         +NKBvibbCwbGmGgvRRosP7UHA4kKTvGsBXEvMZ6kIeAMLze6qCwZncHitq6Itj+sz5Hw
         DO0A==
X-Forwarded-Encrypted: i=1; AL+hErFTzy2ixK+3vTWJGxEtB/+6BvtfK8uSNaB4IS9IlIUhzUkhp0tROjrSbxCe1Jq6SXc3yXXcHiKaUpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp537TLHxCA6JegnOjglMD5/x87wHd9Y9lsqv9Pq5aPKbPRxx2
	XbycRrAFqEd8nj5eHxGPIcsiOp1zqRHEVfuY/Fw+cJJ6DCHL44CYgrcsIz74rH6zNMcPodQGTd/
	hpmbmzNR7DM/fHDKFUmmVHstiSmrGoLEabEpBujBKVw==
X-Gm-Gg: AZFdTZcrWQEfy4bi2JhE5SHbtiaE41sdJH19/V/xoVps3cSOKWu6jrx3JMUf68G51PI
	hrqsUTYAjtJ0b6gUgSGC+5+w+8OXYBqT2bKBtBDrxtdbgkFDPsPSypcPi/BcDtF/eyGAiDdMEKU
	JbVcq7BwaEfnjU4fahkNaTqbDCH2lqzWzjWdy+G10Ql+u+Xjw3y0LffoBXXODE+CsKYh4cAkbbF
	ySxizRgCCP2QkUGx0CBFCCokHO9Br37ZgIA+XB3PqZYOZJ/1RP5W5Iiu8zhbNDJ3exhwpviOt60
	ir+xx/y7pUEoHNGm5KZ+eslfRHuP8mALDIqGx0A63KV7LiWFS1aXsBZILArTjIqLSgbWEzqXSnU
	LZR7Y6R/ubxa2gUkJRCV0FvEOvPnpDq9FT1EdZTNWXI1ic//mnNv53DNQSQ==
X-Received: by 2002:a05:690e:4411:b0:682:af8:b44d with SMTP id
 956f58d0204a3-6820eb81267mr3102328d50.5.1798084025632; Wed, 23 Dec 2026
 19:47:05 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
 <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
In-Reply-To: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
From: Erik Peterson <emcp@enser.io>
Date: Wed, 23 Dec 2026 19:46:54 -0800
X-Gm-Features: Aa3M54pvYt3YBjdm4G7VfkqVu8NBhYVB-_M5zAOnvx56f3grjuoBZdlxP1ylV98
Message-ID: <CAOY-3nDXGzxZVAJDKKxk25P+XAvS5xi134M8qng27YhcqCYRQA@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 5:46=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> > Hi Dmitry,
> >
> > I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> > with next-20261221, your a3xx CP series v2, the GPU enabled in the
> > hammerhead DT, and some unrelated Nexus 5 fixes.
>
> Thanks for the test.
>
> >
> > Display works: the DSI panel comes up with fbcon and a Wayland
> > session, and it survives s2idle (with an mdp5 resume fix, sent
> > separately).
> >
> > The GPU works through its SMMU, but hangs under load. 30 second rounds
> > of glmark2-es2-wayland at 800x600:
> >
> >   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
> >   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
> >   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> >
> > The GPU SMMU reported faults on two occasions, each followed by a hang
> > 3 to 5 s later. The first one:
> >
> >   [ 1142.074228] *** fault: iova=3D         6fefc00, flags=3D0
> >   [ 1142.074285] *** fault: iova=3D         6df9640, flags=3D0
> >   [ 1144.944635] hangcheck detected gpu lockup rb 0!
>
> Please make sure that you use the latest Mesa, there have been several
> important fixes for a3xx in the last few months.

The runs in the table used Mesa 26.3.2. One correction: in longer runs
most of the SMMU faults came about 1 s after a hang recovery, not before
the hang, so they may be a result of it and not the cause.

Thank you,
Erik Peterson
