Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311261;
	b=VImtmp7UyK2Cyyy1tyi3JgGA91ryHmlrTyx6US/2dKL+fYHnBHRO5+TukiC3eakimQfs
	 2HBLEfGDsBEHfJ+MnkMmgmZNBqbIRcUtGbewRYCKWoaV+jupHV0HIQk/21rVqDclz1jcy
	 UHBYb+2xM6bVpYiPE/K+Hnnfj+jUoTR9Ntb4PJ4yuQzpdAcd6xfN6tb/14mcM9IJ8Wov6
	 oKopAel/7yXYObHK4+HOwLfFMg9zH/pniiNtx1dJAT4JkbUNGYN+nRks9EAoFa9C63sD8
	 ZKAPqpE0GAJeuJ6Z5EFeNVQJSeX8V4AKxJqK95lWFGugnWSjfvqYY3HZgnKvUrnrDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=STArO6ogGzbMPlZ1pMAQt65zzpcmFlyFDlvYjrilMAk=;
	b=hEnMbnpoQgqaD2/Xq8ZE7Bp1SRTVC3dRr8l6QRQgJLb88SOHQIDFE6X64cOMyRFnYSAD
	 HpjibTAJMrD1gO7vp2E3qRMG6LNswLxdlhRdHcVWdiNeiDKcJurI1RxZm0QZKKnx/L6zT
	 hsGFHmIoXxF5JS2cKnN6MueHQv1FXwihZQl7mp6HD39HxnpEG575nSmlCzIj6egOyygKw
	 nxKtTFCfXUEa9uh4pcQ7u0p6n5rKpGlGZOasJjZV8DeWGsCXIbk0w7A4RxFxCaJR1XMhA
	 N9dSUDGMN+vWp1jpIApu9fwACESSTV0kRYVil1qfK2nuE2exobVGx9AkehOLqZREulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVI09QzT;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1880960A6F50
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1880960A6F50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVI09QzT
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so8411610f8f.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311259; x=1796916059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STArO6ogGzbMPlZ1pMAQt65zzpcmFlyFDlvYjrilMAk=;
        b=DVI09QzTc6SDCIKZNOsmdAxzNW5vPvBxm+S57NJY0bIsDxuGoV1K0nWSGEKrqWVHcF
         /Slj9POR60gYcJvCkgvW9ndudXJQnFJ4i3XxoLHCF4oR/3ZCvJabK7MfMfQvKBpVAaEA
         sXnwFWMuOgryfyAUpbu0hOVIZ5Vr4xVGs6+oetv0ITLax3cp1EuUd2uP+vNYqBk1taOh
         L43kcLB/1rI2dBdd9JAHiP2sfTMLpX9Rov7Jj2u4kz9Xt5kd0Pr2b9GM2I98gXd+oZLs
         NSnxk8SdvOLW1mgc93z+dIEubu1qmrFVLIEBZHxtOsT5hRfIubVrVxBbzj4EqXQIAKmJ
         FfKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311259; x=1796916059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=STArO6ogGzbMPlZ1pMAQt65zzpcmFlyFDlvYjrilMAk=;
        b=DFj0fNp2S4YSdvsK3YQOTu6j4jdfkja/bzhl9eN+9AireFekx2hVdzroAC4IJooomi
         YVGBTcrwlVVkewtWdaBpBi2k1AuXIO9qWhZEWMRtycou8IkxtBOnj0qKb2+K3q0/QGFv
         u+Png5QC6EH2Zmw58JSTMUizDjY6WHfgJOil9fxuvwLlcp9EB77FuKhvBxwsuzoOK31a
         HBhhN4eOaQKqJGsjzE7+vvt9QsNKQnRm8+NQwsfZEp81IvDvqJwYsgwsx6m1pTV6IndB
         symblc3j+33G8oZjkZKLwR2G5xOobVRYc0yMPAKkQ5Hy/WES+AGpJOWA8zWo3hjuXphT
         suBw==
X-Forwarded-Encrypted: i=1; AL+hErFbFavD/yBEDV4oZjHSq2URs9eW7P76nfbDcKTTmoBtDjUN1b+WubK5WaI+iY3t0X2cHIhQOcJmuMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YQvU6fU920Nuzt/ddWKdwryWnrwq+TuKfDvSj+9lr0wqv/2RX
	VM3rlsOtUf24OTuxCGCdVAWV0hfQREMJeGpTH45uyOLZTu8ZGWkcUve1
X-Gm-Gg: AZFdTZe9t2jYu3mUkpvfGspK4hqoHupL4jPG42BV6xrA4fEZ1dx7xHheMrTTf5vmmEF
	9tjweQo5zwTghZyZzbjCbYBvrSfFx1hahL+RSAGDoaF52+jlNgXjBTwOZRKjwJ8Y6iX7yP2yUeD
	YphDpDLUJFHO2L02keHPnxpVfln2++zDaJHzJf1dmVI3y4EuUglHakWmDaDVmXI2pFRn/J/s9wq
	F96+tR8CfO8ThjP4lNd9MXjQwWFnhQDcAWwy1rdlpbG1Z3zAHNTNpTzFZtMFfsuvCk5WA19TX5O
	m+wG2H12ZHq8aVc3SfgVgVnOuBXTWSelx0DGRcHRFEN/Ysp/ppTdKRZ8BDmz0FSZ7E6rIsmUxrb
	3PoeO1Fdq0iaGzDf08m9TF6qhUP+Xxlu3QWDsZBGBX5y/ev4JsNKlNdYbIQB+Dz9tlXltxU1g2J
	9XesjNCyAGogr/MUOzI05TettqqRJtyq5M53cS+pz5+ea/G5dnzgEzPb1TqoS4grkgZR9x+65z4
	+YUbi1YEPI8OGLkL1r91KeKQ2SwJTwhzC8p6L+/9eCnLziTbv6tphu2MyczbERhxcTs8CvoqfKK
	bRrncoDE5FPPegleoy2WWFTRW6uR9pCccGKBkwkBHeJH9wWIoXvDTjYyqdqim6FmHT1sVm80
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr870058555e9.2.1796311259413;
        Thu, 03 Dec 2026 07:20:59 -0800 (PST)
Received: from localhost-live.home.vlan10 (053da82f.dynamic.tele-ag.de. [5.61.168.47])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm87839515e9.13.2026.12.03.07.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:20:58 -0800 (PST)
From: Joshua Covington <joshuacov@gmail.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joshua Covington <joshuacov@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <masneyb@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again after unregistering it
Date: Thu,  3 Dec 2026 15:19:54 +0000
Message-ID: <20261203151954.139565-1-joshuacov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179629359981.3767986.8254684000680163977.b4-review@b4>
References: <20261124231751.83938-1-joshuacov@gmail.com> <20261124231751.83938-2-joshuacov@gmail.com> <179629359981.3767986.8254684000680163977.b4-review@b4>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jerome,

Thanks for the review.

On Thu, Dec 03, 2026 at 11:26:39AM +0100, Jerome Brunet wrote:
> IMO, the short term solution to the problem explained in this series is to
> stop poisoning the init data in clk_hw. The framework did not allocate the
> data, arguably it should not be wrecking it on purpose or otherwise touch it.
> Just leave it be.
>
> We should however put clear comment/warning that provider driver should NOT
> be using that or count on it being valid.

That works for me, and it will remove the new clk_core member and the
object_is_on_stack() check. So far I have tried it on top of v3, with
__clk_register() no longer clearing hw->init. The tests for registering
again after unregistration and after a failed registration pass. In v4
I will also add to the clk_hw kernel-doc that providers must not use
@init after registration, as it may point to init data that is gone.

The other half of the patch still needs to stay, though. clk_unregister()
leaves hw->core and hw->clk pointing to the clk_core and clk it
releases. Without clearing them, a clk_parent_data.hw reference to an
unregistered clk_hw resolves to the freed clk_core, and KASAN reports a
slab-use-after-free in __clk_register() in the parent test. That part
costs no memory, so I would keep it.

Stephen, the hw->init poisoning was added by 0214f33c4e0e. Are you fine
with dropping it? If so, I will send a v4 that does the above, with the
test for init data on the stack removed.

> The longer term solution would be stop it storing altogther. I think that
> would mean adding a new registration API that takes the init data as parameter
> and provide the clk_hw in return ... them slowly convert everything, then drop it.

Agreed. That is beyond the scope of this fix, and the decision on it is
for you and Stephen.

Thanks,
Joshua
