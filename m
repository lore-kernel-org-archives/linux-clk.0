Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238239;
	b=xKtFN2GI74jHnlQhFLG849gY/3b2l8ZoPz6SC193TUqeiJwKCU5uF6+lJ4MWoYqMTdru
	 9toTEMPRWHCeE0O3FsTO3CtNMO6DnCzzsdbCFl1AcEb4ldLq1HpCIhNstscCSLzo+7Txe
	 UbQUx7CmDeI9hVO65JzNv0hPIsNuJy2NiPCnK7gHDtfsa+odujVsyviHLGE5p4FPdx8TD
	 7UfObiLYxzH51blmjQJCY/EHzsH2q5fArSQIF5TQ/g30HLil4iFMfmEeqHJgC8xB3Vmc+
	 cA2pMuto/vgGKha8TYrSxrIDBb+u9qBl642z87bcmxszSmfla3Ddu2V0gc7Kt48O8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
	b=mLIdmk4GWVd+070SlZTt8fgoBOoII2yF6IT24jFiXcyh+TIXwEBOzXX54xnVPdLnf4oX
	 FbmLwEuFdK3uccy0lWSkLruFfJm1Qj02w6q9WCxfZapWRVU5LcgIjhZmzHJs+1YuVsnZ7
	 lB9CBYz0jpfqZfNjwkbUZwbcgxLY/jAXfedKKviNWLt6bxjI3xGbLv3Oe7cxe7I5gXvl2
	 pzgAcLEZz5dSEOMxIOLgc+qdOXijcXMLs9TsX6kIl3Ox2cKIYbE4jb2cElYfgxnOeBy0f
	 6y1YtWwWPqUvNRLkqGT9et/xW+Bt+yQbHlFVfWULCLlPgZ5oL8fM9WPuIgdwUv8WPaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JBkpnoxC;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAB0606A32C
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 19:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAB0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JBkpnoxC
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso16169494a12.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 11:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796238237; x=1796843037; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=JBkpnoxC/exktxzpv91AJDOTDnCRlRkILpogSw3WudfUPO5gKNVkXxGcaMrmgY0DRc
         mmFiHwpK5c1Wm7zDhMHwbFxYI2tp8jylX1GaHo6XC32eKm/u7DdpB9SB7VexWaav9gJ8
         Qn83HPcKGHVlj05luuAhPwenCYOQM56wQN8aj2J9JER9DwL02JLaT/ETtblZnaEQ9tqG
         7Pys8G+HiudsltdGNzh+/6KuQsW7QwSdRT+XTS0kEW2bwhd9UrEADIvF4Z8Ch2RNNJ9v
         Pgxoms7w/uSmU7Z+Qf7w2UZu/mkZ9529ian2qFzEdC/MnaAJqazobIZyJwNfXTWeljr/
         88cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238237; x=1796843037;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=HVOqXITAQ2bgWz6IqVCeIPUlTU+oupgdO3PcIxwJ3znZRbOMBoEARb9xApqe77fNLS
         Wp1lxycQr3GhFhaFkwZFdKV01FgL4piZ/j/1bC5QkTcHlii0lya7xlkraceKTjEuH6E0
         fZ2eRDYBtv9r2+p30o6PmEFYGrCcFnBIwp3T3y006laGOQQDeIP+hc9OQ3kaDiDj5qZ5
         dwuPMyYYDrChXdr3c0kFN4EV8BBV0BEPMqr1AEp7bNtsO+y4WlxCm4XidOPxyBhH4+Kh
         ysLastVRUVIqW6rFM38bNlgbi+SwJtjAitBipWBaB/8V3wI1tFQPo5YZaqZ6m1b2gEIY
         QRsA==
X-Forwarded-Encrypted: i=1; AL+hErFRJ7pT2iq0rZ/Xp2lbl3vEn3xz+KuEP4y57LAC/qIuySuXQaUR3EwAdBbisDXKucksz8ZgXPqIvU8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ir1dWCO9HxpXr1gp5uW8tsx4eMz7YzN/BAqCv9ir7zNd9TP1P
	u6Np5+2o9HriXQYNueQaStd3DA9Iwi8io8LAMFBN0Fdl2pgZsc75I4enVmgaDNH3T00=
X-Gm-Gg: AZFdTZfIhMQ03Ii9F54lqN+tJOLXhhd00UPcvi1HX2jkWvjUo2UTsy6KwrYCYQY0jsE
	e1s05MN6yCiqAa92j011Wifw44q7OaHIK0vFkixS39GEDnPlK3qOHWLP0MvD5fFwih07fpEWxhz
	nN8eCLL88+92uh+7FsQPa71yJVFADJTFqr5t0D80hEmvGEe59/Wf7G2E9fVgLEZQXDizzZwFdE+
	wOl0bXUCZFOQPLmkYej/fduoXIETyPWOe1Il1JNE9FMvFnGDPEHPySc4EX81qganbjiyYKT9qNM
	Otuuq9I2+ydXzm+9Q31wdtvD8QzGSgQWo8ES5Lnacj66RuYZoL7Ty7oJ7Kxsqfp8uI2j91fSG+3
	Z1Am0MR6Tn9ldwzT8GYNpoojng1IZwykeWeQAzOg2F25mxS3kwYQivwucNrxEVtGNE7gbnAOXYb
	Kfr1YjTHgJS3HO4EsULbAA9xTG7NJktTudPx9harFGSxfWUUMVhjonZHEctwaeaUiQRzlfZRh7+
	sXHz00BzBCyTn4yRjUZV4o/m5TCBwRcfnJMJbHbX47dgENL61R3hUhq9u3MQVbv9RaeOlCYgA0c
	WdyO6cKhL04xpitADH07OwYfHa+QvP1UwYgY+y22Ivq+CgSmK/U/NUptwg6fMp+aBrcDbA==
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr2323916966b.27.1796238236837;
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1369261966b.53.2026.12.02.11.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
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
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before
 registering notifier
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thomas Abraham <thomas.ab@samsung.com>, 
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130145138.GB90630@joneslee-mac.roam.internal>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
 <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
Date: Wed, 02 Dec 2026 20:03:48 +0100
Message-Id: <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=889; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rbwLqRBFMNU7bcPH6+54Ny9ZEAnfGMh8E4lR+27hYKA=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkC2VPtgiNfTlbLP5Qp0Cn85k1zrqHAkZcObgZBldv/v
 Eze/vpvRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZyhYORYUWm0sEf+uf0Dep7
 vmrZijPt/9R+lmfK45ux65aksc9WimX4X3DvxEWemTv8J3CdY1Bo/KxTHMe3KexepVVWrcd2r7e
 /mQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> 
> > Am Freitag, 27. November 2026, 20:25:29 Mitteleuropäische Normalzeit schrieb Lee Jones:
> > 
> > nothing against this patch, but it's interesting that sashiko did not
> > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > pattern?

Those and the other pre-existing issues can addressed with followups.
The rockchip changes are the only one that would normally go through a subtree.

Heiko do you prefer to handle these 2 changes yourself ? it might be best if you
have other changes for us in this cycle. Otherwise I can pick this up directly.

> 
> I have 59 clk fixes to work my way through.  Perhaps it's one of those?

Awesome. Could you please group those by SoC family for submission ?
It would help with such questions. Thanks

-- 
Jerome

