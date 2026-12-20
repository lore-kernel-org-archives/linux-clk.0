Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782941;
	b=LGJmdLxm1i33mNOlDrALuYZFyQtkBQZK/YXnM2JRoshWElhPOHPfxacnjvmG5DvVLchB
	 nl6NTyaL5Eqev/b1lO6ZFKY2z7e0yx2SQ0rvl4HnhLasikpbtR6ZwvCmoLFcvWUdzjqX6
	 hRKV2f4QydkkifkwQ/BQAWWXGfnAXiLI6rCcDW4hkyv4UEp4/IPSDYBu3LTqyyAbm2wRU
	 NS5j4DexU2LlDCwEBQAI7CQXMXAs62iTn/NsLcrUfbry3G0wVsjFxNumuQs4LJ0E5PNGz
	 Bd2JssjGQ611RPCc3xpViBTl4L8OtzXvaw5hitSES1+QTBS9K63uGJFx1mjfP5Rynkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
	b=yfytMooTiENd/BbCuacTT0s6L9ds3mmTnPQYrhvIJh75Mc1jmFc+eys5XwUwBW/UmxvL
	 KGSUFVOUsTeoxaRTfLfwkJGO3++trRdFM8pu9P4ukDrlTVBw8zC15KyHhLBosdTTWTHCZ
	 Bni2CIgN9NAX40BYhPvJqDFqL0rjaU/VbyUymd5JGxGygsRCjlC+TzJZxxVVjoiYCpZPs
	 xmTBbCBdM8QJJu/fn1rybWpRRavjFSst+Svpugo67R2ebV4m/Uckghm9d8y1Llt/lLEyi
	 aLGjCU2NVwjsAZjXiL7GcdmfVBpruhDaFROMO+kj6B9gYdY9K9CbX4iXejqTDkRnKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AF0606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 16:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efdad4c962so12701f8f.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 08:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782939; x=1798387739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=glkzrTF8hQjHRf8Z0wNOGC+oudgS/9rSH+VgaZbMFdgaJrEh+TNOhRvWlKJhJ7ggn9
         tBkBwRN7En9fd7Cr4VQKwyOraUhoYwbiHe7cvy0KoiZbZmRTaXWdTTHU6BNKVzbnKR1l
         sFdX7ypzrJYLBFlHU6sEoqMyRNw++ZIfJOfr+cfpO2kzMrJKQL/qgGQ5j6Heq8ZbCTKV
         x2ue0HI0AcZs2JEgydD3Wt/v7LkC2bINw2WuVUIY0Iu0ESD6/0qO+y0rwJhaP5pqO4YK
         bDuuit1Di/Wb63/+vFKPiOfeZLQeP6WzT68WmH4d9XTT+LU+gdXkxK44zQ1m7AvbJUJ1
         uMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782939; x=1798387739;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=eMQ68mgI4vfNwLv0Ui8/pOodG+fR1GM3NmbOwOnfY4Wz6QDdRZU0t6fqw7c30Lsf2e
         Uaytd55RQBrUTZ8b2XXMj6diRothZi3HztvSbXfeQZbYPtNJCe232d1VgfA6zzFc6qah
         /SnNXNyMDQ3i5QNqwCSLAwwf9ccTwFMxR0OUDAuY7RkSRSWZR/4OnDyuFMKiGL/YUovS
         ok21aXfrTGqrWKIwOoBCo1UxCLYsVrRaV/PXgPwCqL25T7CrZB1ms8op0xSbyZ15RPdd
         CG44bTOtqvuhxjoxbyYRIn7F3inTmiUROAJBOzQ7IVTgd4ZKilhNAQw2JrxEKA1XYTTR
         Decw==
X-Forwarded-Encrypted: i=1; AL+hErFUaWYkexmVftptRhderFynAG9iFoPn1D69IIxtXdBVpAuhzsno5/YFVO7AuWA3YkReNMi7+iwrd/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG04jusd0S28oP4tMUif6fcSkNU35xiBnZyaNv4ue7JPNb5drur
	bwKc0QBSn/R8tD9/+JGuxsZpvY/cc676AjL5RuexatEPLnJysCNLodCu
X-Gm-Gg: AZFdTZdN1n4j4dbwev4Xpm/y/nG4c97KOru9cTyjedJOQp9OD4c5HqEy60DJQ0IKJ52
	7vD5foCKApnJ+VVm4ML3mwMYmwgPouPuAt48Zs8TcyYpo2iSAeZ94MdE1sQVA8teCaD9HqPEHiK
	guyyhhxEGEzopUQrFEFLPMBs7Glq5oA0WESPj4/jgXW/nwIiOvSNXr165iq+PslYwEWGZ4/WzrR
	N83WtC44wIlmzqYlpp5UZAuyhwwCJp1GrV0UZDAfWH361gfXoDmIJHaSB5qgd0e9Li1RktKhudG
	VUDGvIy5Wm7IEOBx6s0QXLPmN2wsygsdta9/hgNbpqFM8OLHESheqCtnj8mqdC+aMKRnj8GYaqe
	aw5IzvRj9ln9wTz8DMkGJGRutjybP3Qm/MChxhwVpt7KR7j4WlKUjVtyXX9U+o3z6jELmyVfgJo
	TrmB8WnBxpXLrhlUdCnxu82klEgoxqJZvmoJ9O0r6z6iHm5aEgQixKAuHhGrOML6PxCr8aqn5Mf
	dX59mwfVwj6ZnbweGhKYe250CGcUXMi/eTVhymylO1TJgiC9dsoADAJSW9yr4DmsQ/LPw+741yv
	HgxtIJNPGvIb7n+fZDxC/t1hG0iOWqDtq1Q0LX+ZmL/mfZo1UMA6Q/fTUm+bcHwkySBGHIiGg19
	fw59Sxc7PT98ItKgoXzi12OxcIY/iXAGAjTAp
X-Received: by 2002:a05:6000:454a:b0:4ef:d91d:153e with SMTP id ffacd0b85a97d-4efd91d171bmr643452f8f.6.1797782939017;
        Sun, 20 Dec 2026 08:08:59 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm11048861f8f.48.2026.12.20.08.08.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:08:58 -0800 (PST)
Message-ID: <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
Date: Sun, 20 Dec 2026 18:08:56 +0200
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): gcc-camano, clk-rpmh and the
TCSR clock controller probe; UFS (300 MHz AXI), USB 2.0 and the four
remoteprocs run from these clocks, and the UFS and USB GDSCs switch on.
Suspend to RAM and resume work.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
