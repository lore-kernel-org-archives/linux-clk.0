Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099222;
	b=hcRZ3bR8IUJ0+mEBqzwYqjxBqngDNEkkB09vGmSW/prhh1RvCzg1Lrb7MVvJg5e9uIvT
	 7ybT4EsLpyjVEG6dCHOYacZVpl+XoRUW8YIdHTchwLLCVwI7/hJcpgBKPG1qRd0h6FUeB
	 wNgBPcViEpmXxAHNZJIWjh7CVG7oOrNGA3J2T0Ro6yo+DvCNnLnoEXg4dNJoYo6AGWwUb
	 JoySeXCK/IKSA0VAsj1evBQ2hvysq6MyLhtC5VzYVoanGvmVVqJVLYozFpfQtxzzrDMDU
	 EpqUx+kPZ2Ox3euEN4+5oOuJD2LnQkqRkzHmB+d9+DDYss5OT7tLhSD1D2z0XS0QbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
	b=GSzDX4OmZYCOOLh8a8Ae4F00Gs3Wgm/vQoGoOyNC/UD4Nxvmu/JrmT4rJHXEIBkZpXNs
	 jgKtcgr/576gnaC1T/q2EJMYKKjplZGICqWyQjDXgv2FOs3hlb+V86qWzepor65ehGwSH
	 99QaFm/QKrNZgD+k+JEmOqeJY8+0/6qze454tiEyLlXkNVLEh/0xiYfwYb0J/44F4OW+W
	 DPVTOZTB0go9eCJR8g2vrq5J2DTQ8L1CZ/Bzin3mDRXEJZgLTW7cwPp+DPFTusg5mzr12
	 iMNWcuLHxi4TZmud90TBqOViRszHdNC12Hcf2Eg6L4y6mPgMoCGuoxKCbVsW+2TcmiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB30606A325
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 04:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so7151241b3a.3
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 20:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099221; x=1796704021; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=F5UN3YjtKbLrqzC6VdnEAyUA+h/Etjr2IWh+s8pHlIZSrlp3V/lsX1jR9fhyZjM9T2
         s0T63bINujwISzoFU5rUgT0NJEDNYfA703WSr5+cYEG2Ew4qekd3ijKaumKEtzoMnTK8
         mDBkYMXm4E3roHv2oNa5fOvqsUOwtKpfMjM9aA2H29ib/iTzgFqmSS2D7ouE0jbnAR0P
         o5qZf3tYOrHgxZnApL2axuYBwK6+A6CVkzt/hHs4nlWwvKXnxfwL4CDeLIoweyswf/7T
         nswSMUW4OnldMGCwl6jECiRy9s2iOt3sBwhum39eZ95qHev+anc519ImPiTGvIa2OGE4
         BEZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099221; x=1796704021;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=nGwb2L/rGjVKJNG4rdJ1ku5PLdR4BY7As+dTooRmTJUlKPouySGrP4Cx7O0nKhg4MU
         l2SJTXS8glMJ1e9IAv4cjNCTWak42+iQSgZVofpW67vmTCV/nmSEq4ncI+1AhAcHZEbj
         KkyvBo2oAPrqprYkbOrYPqRxNBmQtj8vV+Yp5LS9wOFReIs4k7/FU5mhIwI7fV7meORt
         P9e+Wsj4+hHWIdlhFNdRdoOkXpcE8EcoxZTub8KlyLPzgWcBeT5n8phqy4gT5nHCzh9u
         JxQPYpJ7M8APM3M3veqPgs4F5M2pACfR/sxE9ZKzHpbbXZdyc6+towD64CGid2/InVRT
         BFHA==
X-Forwarded-Encrypted: i=1; AL+hErG7g2NhClBjS4IZ0Mjh/vQ+lD1lbJhYglNEIXIK4kzypMs7SdT/FL/qJKyvBsDOYLO8CJZLycrNYc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/l4HBWf+ZfKzW1neWc2hE3N+E6LG1ULKtj9WSBSTa2tymdAd0q
	8mqG2knr3B6WCSImkCnuGjFWnoLEGCY2B7ko3fEJnQq6mrWdHF1dFc3IaKv3UgCNc4k=
X-Gm-Gg: AZFdTZcW21vQb1kn6aVwZX8tL9bCKycDD+efaQ4cFHN7V/9p01vn4tq/pdSbIEt3ujB
	8M/kj3eL3Ef4SCVDHzTkiJ+2TtCq4sI7HYTjpMOabv5bWltp/X86Y1dmrjYge9ExTh+4tyljmd4
	44b4Zc69vtssYo6tXFV92Lw2GhqPgyiBOKg05QBXV27amdAZ3wHj7SJI0nMz7+WTVL6rGqU7DIe
	ozOgLNT15cNl9mbNoO2HoXqbs2MlQwXhLSQYNKQoDFFlS5zl2RRWpTI/VyHl747Iyjw8KIP8uZ3
	IVooP2fRAsztGbpgHIKIBt3BT+eJdz9gpuk8gMn3VVDpvH/xThmTdHZvMc0brPG7tlkE+gGqs1s
	1p5GS1E4LqRoi2R4OlwKevcLsLFVfr6eaoL0CkPmO80zJHxIqclFUpPd8sCX6NyOm55hxbNDrJ1
	n6XoDKsg4wtmwsXYnrwx3V8E3ujocIQyWN54b0OBoU+QKynOi5Y/d4N2h9omOk/4Lo2N0zBJqHN
	qFqskk1LobJVuBIqtpwccOOh4KAtWA8ttvqAJGb3ea1JF8TcIbtcW6kztxBtu6xa3NxiPPyBFHl
	hQdmHlp3OVtz8Lx4BKBuFnMxVKUMuuFYwkCjcvucNmsl43e60V9e32e/0MGezNjP25MpKFA=
X-Received: by 2002:a05:6a20:430a:b0:3f9:bcb9:30f1 with SMTP id adf61e73a8af0-4014c3508ccmr41699107637.44.1796099221307;
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm19222523a12.8.2026.11.30.20.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Message-ID: <bad938cae603f60b550f7efc1c5f37082cb5bab0.camel@null-ptr.net>
Subject: Re: [RFC PATCH 0/6] media: rockchip: RKVENC v1 H.264/HEVC encoder
 for the RV1126
From: Dustin Lundquist <dustin@null-ptr.net>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner	 <heiko@sntech.de>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney	 <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sakari
 Ailus <sakari.ailus@linux.intel.com>, Michael Riesch	
 <michael.riesch@collabora.com>, Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Gerald Loacker
 <gerald.loacker@wolfvision.net>, Nicolas Dufresne	
 <nicolas.dufresne@collabora.com>, detlev.casanova@collabora.com, 
	paulk@sys-base.io, ezequiel@vanguardiasur.com.ar,
 linux-media@vger.kernel.org, 	linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, 	linux-clk@vger.kernel.org
Date: Mon, 30 Nov 2026 20:27:00 -0800
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Daniel,

I tested this series on an RV1126 (GL.iNet Comet "RM1", RTL8211F) on top
of mainline master (v7.4-rc5), with a small out-of-tree carry to bring the
board up.

The H.264 encode path works. Via V4L2 M2M I encoded both v4l2-ctl's
internal pattern and real content (an MP4 decoded to NV12 1280x720,
120 frames), and the resulting bitstreams decode cleanly elsewhere:
H.264 High@4.0, correct GOP (IDR + P-frames), every frame valid. The
PD_VEPU clock tree (2/6), the encoder driver (3/6) and the RV1126 DT
nodes (5/6, 6/6) all behaved; no oopses or warnings during encode.

I did not exercise HEVC.

Tested-by: Dustin Lundquist <dustin@null-ptr.net>

Thanks for doing this work.

Dustin
