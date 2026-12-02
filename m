Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216871;
	b=Ya5JU+OSFYTQHykwUMshMuNcaue48zBBRaNBWvaZgy9KiLS7Xf3sQWNxoqxFNxwYN6Mr
	 8NI1T+xZUeLtPesYOPho/O6i161j8VBOERgKYiXkqY6ill8R+EYA9b2yklSSNRBVTtgKN
	 rs55CRKlZ71aa3p1B4sbV1v0n3B1akLLjlbDngMi17kZasX0TxG4b+hSDWFsnZIWws8cI
	 KlXJwE3AAvkDVSbV1HWkZa0VzZkRV3GvtNRgzSoUQ7VEqdqDldikrn4EzvkETyFN2MxcR
	 bo5yxAbINAD9BDRHTSRSUFSg9PXl8pwTplawTh7npkLoRmZV208dYd9lQAjADJCN5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
	b=J2p/j0LcfmxDvgUXv7vqxIRYM1tACrZhrgSqLY8Xjco4uIbeAonMPj4QUkjZ2A9VXr6s
	 IGk5AY172Hjo5NFMdBGV+ET0LS++BQXAV/XgxQEe77oZVkzTBgi4KVS1zec8bMSZh7wj6
	 EKAq0TYXnS2RfIve2p48EaPOL88rOhtLmRBptk5wfwCrx9JQHquDe25k7L2zPuMkegHIJ
	 PDq1TFleS7gZO3QqHgwSFVfC9uUAsA4T4rNxetGKZrK1CI5kAp+E4x4efVU2NGsoyQHft
	 +tcAI2wykeOTLKEvDOIYte9/Elk5umMSR1ieY7j+JFzVwZCYDePLyLlcslJI/UQoKmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpTVmNDl;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA42606A31A
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 13:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpTVmNDl
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so81369725ad.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 05:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216870; x=1796821670; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=cpTVmNDlVgQKilnOjYDZrj1lDE4a8wYgVT1gd/enWN/jpYvczMiUmn/QY2nAR+WTaJ
         1RDwHbAr8zY25k/FV6NNF43Ny16kdg/D6pCMpet/WKm9nAxbh1NTFcr1EpdD9kbQatnR
         jT0SIHKL95eK3FasEdXrc9erq4Z46YxD+/nIuMJK++E7feGWsTw58bHlrRWGMtGqP2Gg
         K8iSZv7xFb3c4i7n2XOrkvBoU1AD+SSh3HxMHTWbfRdIh7jQQf/GaTTesmBjioqwP33k
         SmjYOEEHRG4UK7XL00m1mUYAkQw20EiB95PuLSVGiJ4jKacH8uaPXS0k091sgTlne8G9
         gTlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216870; x=1796821670;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=gKWhVcm72TQwMDmxWSq9t94ulT247y/f62b6oyQxEG7zmfmwml6V+ZGXi5mnjcicsQ
         9/c2nKvgBeMj3jS4ymb0cVLfdq1jY5E6ZBL378wcRJzAH2J3Ps2WWrI6/hYT6zxI+1fo
         F6DZP+DJyGVVBhb2dXmnFHGBiS7CKTRmzahZHe6KObQ0ylZX3CYjvFGT+kQrizQp9xFP
         sjZAAm+GVAoag4zlY7Ho1URIxvDB/P6+4Xk3hdrMsoa0dTWfkOHotPOvShb8qF3gP/6i
         viNWnIzHhUc8SMp8PD8smcCkKKTmR1xMKGe+dDp0UzPkEnV0zL8JLNwRehiNmmDMO2BP
         M75w==
X-Forwarded-Encrypted: i=1; AL+hErEd+yhweocOY79OzbIUeR/H/Tz1uicDRINwk4e2sqigu4qth9fgUJPFTQvm9oxKvSTPLIM6oIjNbDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NpPeIpwFMYTEAr/WDPAeYdoVDj4B7n9gy8gTOaIqJPIKUVhHd
	TZdeM4A7C9lSmnEvwGtNWPt7bqnw2DicXm3pyoGsOF06qbHrphe+BZnD
X-Gm-Gg: AZFdTZeBMj2cGk311UX/glrxgwTzZjto5O4uazYrEHycbvpmqJjU2WUrzn0zRb8ZChq
	J2xTTg7VM04JsyrRBMl4ZWQL79ILn8RAb/vGwLgm80iDQRWO8BcniamqD1Tzp1cmM+TAsXhhxmm
	aFhaTK5GDikBT16NDD780bgfY9wt3KxkGtj40EL8+ll+lj5rNzrgg/sB8bX5poaDUxtZdfRGgAr
	6wgLUDL4WeGsiSXY+C2jfKN6ycoxGbbmIk8t0cy5e9dEJdosrXrefW1jhDa8dhoFaZ31nWoFFzn
	MNDyslGrS8N0nuuowI68lb75fJM7syEg/AeREL5Ch/T2BQaZFAA4QEHbvFzGLwv04VwvCsflMVK
	/dvTnoIBzlrFr2MZ2np/WbJo5G/dQaf8ogkZehzVCYqKJOuYXq8/MCBU+LeHB32axNuMqhD3e+R
	/ux9GnXsAl5vrPeuFXd4Ark+XuZM1y5rqmM2V9PoaVTx7AprEKmWbLasIU0l3WW0GSt7g8ydN3x
	jBlFL/vcODrDH5cj2MTB8VQ2EV1uf/fiPdi0UugQdjKUOoFAiKxQai/ElmeTU7LdCjywKSsIwhK
	vTyODTLLDU+IMpz1ZEUEg9eO85tcckDfZLu5
X-Received: by 2002:a17:90b:4e8f:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b41c959e46mr45557107a91.45.1796216870562;
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5a17a9bd1sm9206671a91.9.2026.12.02.05.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:44 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 03/16] dt-bindings: display: spacemit: add K3
 Innosilicon DP/eDP controller
Message-ID: <e4456300-9128-4a34-b951-e3991f598937@gmail.com>
In-Reply-To: <sashiko-outbox-239591@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-3-ce6cf7988202@gmail.com>
 <sashiko-outbox-239591@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:38:02 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but DT binding schemas and example nodes place clocks
> and clock-names before interrupts, following the canonical property order
> (compatible, reg, clocks, clock-names, interrupts). Could interrupts be
> moved after clock-names in properties, required, and the example node?

Won't fix: as on patch 1, there is no such canonical order.

Cody
