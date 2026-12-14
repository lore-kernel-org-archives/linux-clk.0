Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222762;
	b=eEibfw06AMUIZcOKkXWujF8z8eFLJkdPneCfp9twHOpAZtmDPg35fA0qdMDC4GtiD7FM
	 ZcjHlK6JC6SI89SsajnF5jjXZ7MO9n/gTGARHu+N4om+O98N0bG3l6RRYCwVYL812QJMV
	 869MH4LrHILTjSZcGMOaLYCTVstyivVUMuVBsB9/jg2WvT5ms37/S0Ni79mrUlNOryGL9
	 82wVSS6NqJWrvqlaW1W8YD26xnuhKbNXRtB2yLSUadvdSEtTDVrqBYI4zU1OwIYX+sjxN
	 Gs5oNgXHbBroaBXU81Trn3/GfWncbD/v8NKZjNYDKbskU8a9eA+nVQu7vnRNa6n3q7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
	b=npw4ZzVq4vdY8g5jYK/4UvhlDXkOCs2eJ8qWcEPB0ZN4BALXdxwFwhqr/qM6B0bRAKhT
	 Z879lntZAxR78cAarZBemAdmC0NbA68JaEOdQP1IpX+2ftcceZagHJRSN+pD65QUJtdlF
	 bYWMy6hX9Oih/tXkzrPmginSP28zicUtwdYyvzeE6SFWPKfSaaHZ1J5ZnbZRLFX/wx4l2
	 5ZvsOkVzaamc+DS69Xjb6vg2DerMlnhgfk7hLlzoaeGuqhtwDwFC5Ou9P3B7V/FpqlHfL
	 aFelUGFuCtAIAgVbDKPPP/HvPcZ28cJ10lJLZUoUSG/g13Sjy29Em1DJiwgVenxhZRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098B8606A32C
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 04:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098B8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2961587a12.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 20:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222760; cv=none;
        d=google.com; s=arc-20260327;
        b=ikmhwpJWHT59rAAfKGRSX7PzeEv4ncaZwXB0aHFkOQyVaNWp1uWQSSuAvQH9qzYVeF
         9g409SBQar73/PVG33jjsIajX9ddPcFSFUQF5scif4W5rYIeiVP+3lkx3KvADcbG2kqC
         J6/be+kiu+cecPHjzlaNi4L0PGLVo7RW2RXGh+1mORMdnabR+6donDvnpLOY4OGSkMEp
         fiKM9UCmh9FhfST6AQbce/kqxST8UfopIWFSw06oc4sgapvVjB/OsBke3YaOgYF3JZKt
         Jtn/TNdoAGrTVE6k+xccSsO9nt17Ij/wF9vhsIyfUuhXP7Q9VfZjawjHsBtdRPpApGM9
         hqbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        fh=/VFhjqWBxPlBETd3JJ4Q6uFNV+8HFt7+OEyBDPdeajI=;
        b=ldf+A9uycsmjDl5K5D3PytSDBCpZ3oFyzpyjRdTilQyknBvLZDE/nnKNtx9xx2KDgh
         gTdiqXJ/fL3TFrkXEq9KfPRBvkP+QXgYAmuOkI/E2R0MqbNdEHDAz5rC9ZmPtmhEEdCe
         b/RLc9AnkPv9ZLCwUbgcN9ZVLNIFg2fWJRZWAbwmgj/X+hzJdcxVO+Pza9dpAr2tOkt9
         cHJ/O75ybdn7BRGRRfg5OsGdptx9YroaKN5cZ46MQc8hLtqPGuRhVhs4qvgiI/jU30HC
         r5XdEGeAjPVkR9FF3h/DbBsCR4wN7zJTB0PhsP1EOE2Ieb2ZEzGz0YIJo5adWFMo6cSY
         oOsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222760; x=1797827560; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=DndAeBOKhEB1CEgG//sqc2f6bKbQY1ALPqKrIexwV4YN6LixG0OWLZ13LYjaMm/cOz
         gsllAB4Oa09lW34JARRySEBzw7v2ShkUl1zy+j1lH+KQp707K/0ZpQcb3TKVwVaBGt3V
         E0RKRLsD8Ca3UY49w34e1MGsyLzJDKY2lN8ufYURWJ2SFGbYVXhSOuWxLT2e/Xmf59OO
         Y/ioBJ7RPcd+FLvKluZWF4f/wJCRJfZTX8q/lbk7+IFtWOiXvJegrbkS2kirsX8g9ynL
         U5T8900UCJE+mSsqYMzeMS3rbtIXbvzywjaEyeM56H2Ezj+ct+GYH8Te+ZCAxpiMSqTN
         Ettw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222760; x=1797827560;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=asS0DXWzkKyFig8zEM0mc5VKwRM6wt1oyRRCXiM9VlQpdmDdtlOdz2yuUSYZNwIBUL
         I4uz70esG1sju+/t0Q5dzQClP4RN8sB+COZe9G2HKD5ePoMU0tMiUc7gYhUj9UiMrjR/
         xn4SEt2YnajhFYbDf/OIKRCeeUc2RtqP5OkO/j0qsS2nnXmKuRWyqtWLZDRjgQVQICTq
         KlCDQ6lDGp+2Kd/TI6deIGROTdYynCZDL9PQSR9cdmGPFZo5VHzf1SZZ/TWAeYyteRFW
         UUspGcj62eGggXlwRrZBb5hxWah528PIRMCPx8Iqs0tYxxAA/L2fghlqpxmoHsU3mmH6
         FZjQ==
X-Forwarded-Encrypted: i=1; AL+hErGcsBEcBw9ouH9+O8yMGkT2OBzNJpFcW3ZxaxaCqkSfL6atN0ysmr3RMHayzTq3sterzOSesGrtwro=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoAbQLnafI5Vxacoll4gM2V4uijoCrUxMuHQr6bTu2tyEqzQVG
	pBHU1Wb4BhTZtmO6zlA4GKEmvRs2P3RXj6yFMe0CjE00X6Ajp/ZCrqGDYmsSV3ExdHUe2zCc006
	LNXLNx0GNRA+Zxy1hHPJyGeDN04NH3zo=
X-Gm-Gg: AZFdTZdTf2EpuRwLWiqhZVPu9am0OWwudqW8JM9ber4aX5npKs4eL+rgejAJXcyaDGW
	2uQXkeTVx5d5CiL+R1MqQgJ0x8PMRW32hZTlM4Plq4Jtu+mCctAkDp0EXiN3f9gTzerCorZZ2A3
	qMkmcI8eFCo/rjeuOpCVEab3IbwzkiyDuzc9MwEPzB7lUdArZCQR9kpQ+sJCAIEc1rovQTcsrwJ
	u3X2dVtAMQw4S+zQPLs9n3DbWIMZMtCK3jPGPIQ2qKJd+G4kEFOjHIYe4tJZdUrOEGmQR1fZoeG
	UoKVb7LM+BxnTO6FHuALlSQCH/XWpRG0Fy3tt5xqmvfLJkXG6NKG6LMMlGTpfjLTzQ7OC+PJDeo
	gbI75cRjeAQXB4yVeAwfYqX8xGAbJ96xRX7GAlQys4VrVFGaNbPaiU2lkZl2vREZom6U0qKJ8cz
	c8JBF2kPytTOoVsBoObdQNGNE8llPl
X-Received: by 2002:a05:6402:551a:b0:6ba:728e:2d1f with SMTP id
 4fb4d7f45d1cf-6c3c61b3764mr2265731a12.19.1797222760471; Sun, 13 Dec 2026
 20:32:40 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722016189.1367844.8269469647512611580.b4-ty@b4>
In-Reply-To: <179722016189.1367844.8269469647512611580.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:02:29 +0530
X-Gm-Features: Aa3M54rlS-moqTEHX9UxwAvuSgz2a6LXYtuojqhKRxA67wPNxSmVe3Zd3wfWtQs
Message-ID: <CAA-+ukJ3WN_jCmra_CN2SOoZi8Uv-kneSAbVeo55Y1D3dALEHg@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:19, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
> [6/8] dt-bindings: firmware: qcom,scm: Document SM7250 SCM
>       commit: 6a303ed5f5d03d367491956d2c0cc996df75ef0a
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
