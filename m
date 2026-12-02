Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240009;
	b=DK5J9BtyPDDYMMh7L3zoFnDl6lNTnZN3+FSVK7nTRG8kGS/y9OeA/K6lyen6SJOZjfDF
	 vr5ojpbUMnnzFMiHOU5Kx1N+5MrE5ns9YaiIAHD5nhAi5iNUG16spT9/PZVkDhxbUIfK5
	 ml5tc0T10CKI3l6FVPs9nxwqIvol3M4R97i85/Ubyb8HOLQlqSeeWZfcp/hBNB8ibVNFA
	 EdruiZ1HSlfldlkcwevYT5EHS9wWEa+LoJ2Z+1q7Hm3wTOKsKAn/yAw9riy69XIOBEdVe
	 0K6s0s3tEmeeKG0GuB6bNTqruJHBAcUswfuelq+A45MnhTrAtWxoiSv3+Jw8jzrNUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1c17NNB9an2nqqe/XZhcM9yTjxjh2SwV5bjNwxST7Yk=;
	b=EcBi/mH3NVMp1hW6dtMNlV+1QYr0LEJ1C+xSIvSM2F3cXSKjY4AB7f47kFYOk/tzsgPF
	 C+qrX3E4k55OtpcLTjaMOmuBGi1DMuzIQ9OYqKSCKIOEemj1I0qin0RqRTlUtmgHxsJb0
	 Z9eDzBT2UCXtI96R5afGRRUUmaL6Qyqkg3MoQcMtX5FjSN/kjvwxyjOENgYWFxFYBCKSa
	 oI+YFP3b84FA0LrFzrdkEkoo/ZeB4/uJ7nTagDzgUZnFmpPnE61lckMU0riWehKbZOkk0
	 etNUPusctbOfUoV+NsBwBoL/VSKp7ir1C9Ql0Dk6GCJ2qgTsEHfEzaIrIZOZXN5VsoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LM9sVj7V;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F6E606A32C
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 19:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F6E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LM9sVj7V
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so15822431a12.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 11:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796240007; x=1796844807; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1c17NNB9an2nqqe/XZhcM9yTjxjh2SwV5bjNwxST7Yk=;
        b=LM9sVj7VVi62irfbb5xnpGwdR+AT54dUtrVQmJwqbRss3EpGxv8eV+wzu8LHyZBqUz
         4+G8NWc2NvY6A6+B30vxEmU0yMFQuQCft/rGasHb0Twg5J2vb4ymfANDGT4IQleGBoOX
         DO2r0oX4QJRdf9ytixqPW7dmCZidqJI9iN/0m/8zuhhDy1ctdtS30qbEcFvvr/Pr1GcP
         FKJ0RfxM7LVut/6aI3errkErbzmve9PJuFDrSDIcVLys3D3we8/dBMgW8IpPOk4xS+rL
         rlorb1QCI/nYdZAo7Kuhp6QjNTtnHj8f+7aTFRivtI7FvtYswTHkVJkq0aKjxRFtelJH
         kJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240007; x=1796844807;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1c17NNB9an2nqqe/XZhcM9yTjxjh2SwV5bjNwxST7Yk=;
        b=NPrUFUyoe0B2j/uKjfrteTE+jthHlDI3ZZnQBYAZf/Ixy6NIZ+tHySTkzIVCkSaC57
         gFf/+mVWMzE46LnSGsfVo1A+iSciDbyND4F1O1DbqXkLV1EDeJ6KJQTGzc1mVUKDi8TM
         iPHXjPGOTrNrt5ZE/nFW8mLBHpPOB5bO2vZf9b3aXtoFvdNZ6iET9rfaGD7bl5k/W9HE
         1faOEz0WGw3vSOwaNR3dt+psqUS/QAeE0UoZ0sQbJJ2vp5yPTP8WfAkMVH1sYFd0/ntb
         VU7o/8HE/E1xUn20Umt7vJoZSI662ebzC8I3Fv2AEHNjkw3JtsePRLHfyefsWqMMBshY
         hhcw==
X-Forwarded-Encrypted: i=1; AL+hErE9h7PR6FBFou8N9+U3QhUsXpryjiOyf7xrlT4dQbi13LNdC1jiuxa29kEWNAK2goRUOQ+JsTA5qcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gSfqS05ZJR/lojBtMMyMa0NDVKW1HMm4Olv4BhOquvX3d5CJ4
	zuwm8nFUv3NFaj2mKZBT0A2dXcERmVL35hguqYw5EjZbI18kXoDh42KY46SEJ1yCzgA=
X-Gm-Gg: AZFdTZeQZ2uJZWN0R/z8Y9w+lp4IAslmmRrus9Rd/srQYg2iRrDH3BmZTFlvpmX2XDR
	LiAT5BkUIcAW41kgCKGB5R5mk4QbWAC/6zb3YrjynlhsNo1JkbZVQ4x/8f6fkT83STIQpbMDkOC
	kaHjCTILUDlrroKPbr6zihEFQZonjXeaOwupKA9+3YFguYAjInM+9Q8HKgB9X5gHXgyN1nT9WaQ
	So4EWW8hks8MyIdg0DiajiEwC1osLkopXHi4lzAVXRZZKTptwGPPGoXz1/20erZekWoEVRUWO1L
	h/pYak/cRE3tOKjNk1BusyTzwTcPg1C1gQhE7USs+4TUJ6tmW1Y3F36yiPZUgxu/XF5/HnaQ/HA
	eBxkYDqz3WYmLd7IVnyMC/3zCJkn+RpzoMm9Qn2rG5NHe6kLA2RZYM6o/o9b3JKmGp3BGmspczK
	+fEVgrXhq7sG65yF2ZnK+4gftv41rfbmq6o9RgPmF4vUTuC2UUl6akqzOi32eq8ffG0wAmRf+XO
	9/IMeDb8V0kJdYubjN0bP7xBrtJOFV5pJlWW2zS0lqHXJEhjzMSGDRAwiIxh9S1qJobKUkLESbK
	uI6scNh5N3IpuzpBcVjjQ9HBUr9Dv/ujhpgyUE2Y16eBgICW
X-Received: by 2002:aa7:db4d:0:b0:6b9:2910:423a with SMTP id 4fb4d7f45d1cf-6ba37c7bbfcmr22321851a12.2.1796240007240;
        Wed, 02 Dec 2026 11:33:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm17322258a12.22.2026.12.02.11.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:33:26 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 0/2] clk: sophgo: sg2042: Keep gates used by
 firmware enabled
From: Jerome Brunet <jbrunet@baylibre.com>
To: Icenowy Zheng <uwu@icenowy.me>
Cc: Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
 Han Gao <gaohan@iscas.ac.cn>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Yao Zi <me@ziyao.cc>, 
 Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
Date: Wed, 02 Dec 2026 20:33:24 +0100
Message-Id: <179624000421.3767986.8173736547788472972.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3592; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=CJzoZicZTSaWgD0YhUFtPGelbl9CVtU8IbuYqn/rEBs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkCRS2hrzYd3Sn19vAib/H8jGVSATe3PPn27KlQ8KFnO
 SblGS0tHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIikKG/8EyzQkW/YtOZPiv
 VLp52jWq9qU0Z6n2Vq4VRTYunP94fjP8Zp9hYxTQLpmc+DwzxCxdv+K0eidvx5djRQxWTe3HnyS
 yAwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 00:29 +0800, Icenowy Zheng wrote:
> 在 2026-12-02三的 08:50 -0600，Rob Herring写道：
> > On Fri, Nov 27, 2026 at 04:01:32PM +0100, Jerome Brunet wrote:
> > > > On Milk-V Pioneer, firmware uses I2C0 for the EFI RTC and the serial
> > > > flash for its own image and EFI variables. Both sit behind clock gates
> > > > shared with devices Linux drives, so runtime PM on the Linux side can
> > > > turn them off under the firmware, and GetTime() returns EFI_NOT_READY.
> > > > 
> > > > Let firmware list such gates in protected-clocks on the clkgen node,
> > > > and keep them enabled.
> > > > 
> > > > qcom, the only current user of protected-clocks, does not register such
> > > > clocks at all. That would break the I2C controllers Linux uses, as the
> > > > DesignWare driver needs the clock rate, so here they stay registered and
> > > > are only kept on. I'm not sure this fits the intended use; suggestions
> > > > welcome.
> > > > 
> > > > Tested on Milk-V Pioneer.
> > > > 
> > > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > > ---
> > > > Changes in v2:
> > > > - Drop the EFI MMIO patch, Ard is taking it through the EFI tree
> > > > - Use protected-clocks instead of scanning reserved nodes under /soc
> > > >   (Krzysztof)
> > > 
> > > Hey Krzysztof,
> > > 
> > > Using protected-clocks in the way proposed in this series would give it a different
> > > behavior/meaning compared to what introduced it in Qcom:
> > > 
> > > - Qualcomm skips registering listed clocks. A consumer requesting a listed ID gets NULL.
> > > - SG2042 still registers listed gates and marks them CLK_IS_CRITICAL.
> > >   A consumer gets a valid clock handle, can read its rate, but releasing its enable
> > >   reference won’t turn off the hardware gate.
> > > 
> > > Having different meaning for the same property is not ideal, is it ?
> > > Eventually that might be something we could fold into the framework, but that can only
> > > happen if the meaning is consistent.
> 
> Well in fact the purpose isn't the same on QCOM and SG2042 here:
> 
> - On Qualcomm platforms, all resources specified as "protected" in DT is
> really protected by the TEE. If Linux even dare to touch these resources,
> the TEE will consider this as tamper of TEE security and hang the system,
> so these resources should never be touched by Linux.
> - On SG2042, there's no security enforcement on these resources, and Linux
> has the permission to access them. However this will render some part of
> the EFI runtime service unavailable, so for the sake of EFI runtime service
> availability these resources need to be kept on by Linux.
> 
> These two behaviors are not possible to be unified, although the latter
> isn't restricted to SG2042 and is common on EFI-booted embedded systems.
> 
> Maybe a new name (instead of protected-*) could be chosen for the latter
> behavior. Considering it would behaves like the `assigned-clock*` family
> when in the clock framework, maybe something like `assigned-clock-on = <0>
> /* doing nothing */, <1> /* keep the corresponding assigned-clocks entry on
> */;` ?


For sure, It'd prefer if a property had single meaning regardless of the SoC so
not protected-clocks please.

I thought this reminded me of something and we have been down that road before:
https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git/tree/drivers/clk/clk.c?h=clk-next#n5600

So apparently there was good reason not to do this 10y ago but I don't have
the history on it. I'll try to dig.

-- 
Jerome

