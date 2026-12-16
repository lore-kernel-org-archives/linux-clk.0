Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393845;
	b=Wt1X8+3zeP6fyQPxthn3SXXhNS+nrg98CfE+qh9313Eq1V3k0T198ehebd379HKPutB1
	 5QT6Mtwvqxu7NkFMPrlQGKEWJV+Ag9JYDw9kovPUWa7Kwc8toc4ylfTM61FNl7WcD2gGx
	 TBDWFwqq5JgTpPSZ2k8o/0TaeqbYkuD+3koUG1EEi6pNSv1/EhciSTwq/xPHahd1X94HQ
	 7VIeOdVRAxt8DUGv1s1ChxOgzv9xLMZmHV7Qu/TMps801RSEX3eXM8O/dbA3xIpk6navC
	 6JTC+17JJPw002CN0ImLIGDJVnrsrG5NWzt4ZAPHOaNHr/IkY7vj5R95vVBqY4Yjq1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
	b=X0tVieRHWd4IFhXcuN7fZGffLaXnuoG3elfdsDzuiKwengfBJ1t2tvh86mk74pTQqdWV
	 LXxn27H1b2JHX36EcahiiqcWDRdZRQf433ru8Jr7EugtPJbqAEaR24tBRHTcF3i2NspHV
	 hYJPUlexNEPozA9KSaiQSMWdzuXxsn4/rPnm1E0BG4YGgNcP+hZZoJtfxArvNJA1RP9LM
	 +rpD7w823ZiBPXaFrZ2qBzubYREqPf+8FpZK++bZVniA81zbBNeKZ+te4n97ejdoxfUhg
	 +fZ380WeX1ama83HjK1+Sw94K+3jF0poouZG3TjTTMP8qPwnjvfmOhPHvSJG792/v+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJciBczI;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D189606A31F
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 04:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D189606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJciBczI
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so496521a34.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 20:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393844; x=1797998644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=GJciBczIfoWFcJYa+8wQHsjzskumGzXj0UTaiw+AxmvYwAAtRPNGtKyUwy5h9z8FDa
         iwHhqbh6l7KVryfOUGJqNlDJ3rYj/KZwBeN7eb/lxNlUd54xcODIwJXz3crC2rMi07xY
         ysRpv68qCctEKcxT/K9i2WZnj+29YQ3VA4C9jnRnXOONsDvTvwNhSwYbB2yGpyjWbhuT
         Z9hF2zpaoAK9Bi7uHrvIdrl348mOxeJs/88WlD7w4LymTC4fiCn0DlyW8F3nkOJRoRhH
         Q2FArlIaiexIKxmCHq1CGfZdNsYQh95Xh1V0ZrBX8UIOshVGTmeeMxq4OmRMIfb144pQ
         z5kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393844; x=1797998644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=TKZ6idlEJZpAnuMEC4whSuFW0/DKfW4dIGCx4OkeaAIRF2q+2KdInavn5bcRxeGPLF
         eNNby3eJJR0ZcIQkPpKidVZjm1TMR4So8axE2Vv7FHEz38PU8snTWxIvarQmjm0w7sOE
         98Nr8YkJe4AmGQOePTO6dUxtiHw1tY3OzVq6GIJbueFoHKuIcFAjecPz7UE8IYsqD8Ab
         vOvFeRGDzW3Q+P+LL7zZT/iotwJGhLfeEGgrHF7oJo64pg80g3eeyXZs2YHYbtTOX7Ak
         k3Dv/qQ5PJz/22rSA7fjuO7zBqQM3CjvlKVyuOY/K5GMt12qZtg/w6k7fnupnJqyvWEo
         FLLQ==
X-Forwarded-Encrypted: i=1; AL+hErGk9dGBjt/mBabuzXbWS4me4Pt3TwOP9Vjkwww856jiJ9Bib5+lDEqizdzXaBYrgrvnFIZ+XVm3YYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz2NiXYKIxY1OCC733Dtscjr5U6e2djzSQLxJi2YKbY19evPWI
	Bdf3oY8tGtCfMnW57aHEG+Q8FGocnnACaUjVYKxM31cbh/VzgSk86xEQ
X-Gm-Gg: AZFdTZfBKdgfe9iKVhyyJf3EPNyFtSTUghVcddDA++Q72Jb1Z+f0Mop2iV5cAhBa56D
	6IyVjawYBr/47sr+sMn1CgiqVRzx6sLLESGKonf+ngwfPYRD6LMqPGaiaQGsO3VYgfbtgVm7zjL
	VgKeswXRhDfm2W6wXoHHeYpilDN1hUPvsE0xVDKuerpcY3osuyEs8kY2+ISIujHfgJU7/Q80nSh
	QiqtCNyuhnP17HIp0mi3WkbNRn7W3azOomjv6InUcojd+Z4o8+DB8G+v+2q7HCs93qjg9YnHVC3
	p/JRbdn8knWKxxbfXDvxvvNUpn3/9zrVmY2aa/Yb3OYMWRzPkvvZL0eSkglxBT9jTqhyw7/PtIf
	G5ZrFfL6dx8Qo8/SLNWhkd64paTKi8F5ZPuvGrVL45cfNMFO0O7NGKO8avUAO1pP8nhdMfVEtQp
	cdpgbJMcDZogMY+Rf18hn4mHADrpeB6ZiEpcTOCs3SwvvZ0S5H5Pj/TuEEiehMI2QTU2PPudj9J
	q1xDbMzkpz/ACCx/vc7MuvZmYE/iwcOaKrYu6jvexarnYpEETLDQvkoIFwW9WQsCxLb2+w/joaA
	mekED6C4fGG5wDvDmngoAY3FQA8/0oEsykR6br+snHpOR8YKnKSfUdN91EnBigP7s1s=
X-Received: by 2002:a4a:d84e:0:b0:6e5:5dc5:14e8 with SMTP id 006d021491bc7-71ff80b15bdmr647174eaf.86.1797393844434;
        Tue, 15 Dec 2026 20:04:04 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3571453fac.13.2026.12.15.20.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 20:04:03 -0800 (PST)
Message-ID: <42f6417c-112a-441c-bf78-bbdd91393b90@gmail.com>
Date: Tue, 15 Dec 2026 22:04:00 -0600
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
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Akari Tsuyukusa <akkun11.open@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: bmasney+clk@redhat.com, conor+dt@kernel.org, devicetree@vger.kernel.org,
 jbrunet+clk@baylibre.com, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 matthias.bgg@gmail.com, miles.chen@mediatek.com, robh@kernel.org,
 sboyd@kernel.org, wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
 <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
 <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 12:10 PM, Akari Tsuyukusa wrote:
> Thank you very much!
> I've added your Tested-by tag to my tree for v2.
>
> Best regards,
> Akari

Thank you Akari. If you're not planning on changing this patch in your 
v2, I'd like to ask Angelo if they could take this [1] with the rest of 
the 7.5 clk changes, or as an early fix for -rc1.

The infracfg conversion it fixes is in clk-next through 
mtk-clk-for-v7.5-v2, but without this patch, every MT8173 board writes 
one entry past the clock array at boot (KASAN crashes it), and loses 
cpufreq entirely, on the A53s as well as the A72s, as in my test earlier 
in the thread [2].

(Link below for easier discovery, since I'm replying to a reply of a 
reply :p)

[1] 
https://lore.kernel.org/all/20261129014745.3375923-15-akkun11.open@gmail.com/
[2] 
https://lore.kernel.org/all/f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com/

Best regards,
Ryan Brue
