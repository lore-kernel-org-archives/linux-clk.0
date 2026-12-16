Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415610;
	b=JHHS62+ML1Jh2vkVG47ny9iGzzZ4/jz42XfMEXHxN7zGFKxLMN4JMz7/VEDJ17eECGPS
	 7H8ByRiJojGzeJwQBQdkEE7lJVbHcQIRQidZG+kay73jEkUX7GXp1i0ESKBKkyVSdhASc
	 WVHTRZizqQ/G+KC3Ct7w1wz9iIvRibEYzKWoP4N00NproMoxRILdFep8UYZAZ9oBAfu6+
	 vtcVgh8bbkxm1ZRyuCKdN5J3YAEeFWtaCmQ/v2SCwR6UwWYsCbRprChIPprSz9pQLrzmg
	 lVU31qZ1Mh4O4uAJgs1oVSAOWcFk+StLlBjjmBjRbGHAhqXtWYvyjeRXM0gfyKSkZRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=;
	b=wiYwQlWlAOyaB6rEkOZ2KkyVQla06aVlHAGiXsxPRPFWeUdEagOqDsJS7Dx3HQPlLUgy
	 obkJzSebly0glckeuR1sePWXuRfbYap0R8hPYP9SZekhRBoChFQqzrOVrJZQcmXbVsKd6
	 SFJSOQTcMWtjWWUzAZ2PaXTO57plruwJIEzuPMyjpk1ugZsPb6wqunxM9GWZqmw/UuuAe
	 v6qTZC2t/DxRBuG6nxxNvEwY5Q0OiKJxW/5hvYlQLnSPdKpsK2fJCTvIzlfgcOXK6pTJG
	 BlsBdYK/LttVhPy9t4PqBtCL+zoGfOE/4sZWt6vYGf5UfdGWlIiGAREZ9ULxRi6cNfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I06pLox3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYUwX2XX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEED3606A320
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEED3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I06pLox3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYUwX2XX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B1N33435878
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:06:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=; b=I06pLox3TzPlPJot
	uOhU/mSVXtXki5ObO5NyTVNcRzh6pK6g9QUPPPXqrzN0L0gAB6qRaMMGhEBoEw9v
	v7/zSeWqVYZqsR+3Jp/uAfwXSe9x/60d3ssktxJ7iiqP2XzAqqYQNZOOU6BV0vHQ
	UB1VAOgc1TyzqNQ0zAiSUDV1vEeAw2wfJzdZE4aDVIhaSKCdsLn6IAG9xbcyJ23f
	mUz0dEgGovJcmQyOXgQ+1sHhS9/kuNnLkC6LxyabPNdIPbr9S6jy8B7/INtg3wQm
	XGIKl+TLNGq3c4DV3HelOFaCKLxkff0YI8u5VsgGLjkaikUxXJcGi0vXpgLmgMF8
	DV6q4g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh226y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:06:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f5dd405cbso3885881cf.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 02:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415608; x=1798020408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=;
        b=DYUwX2XXPoDzVrOdPdemqqXC7iAsZJFO4f/DPvljhfmkqaAhPBfjC40ni4UetIBHdz
         RWNLbMI8JfQqs+FiRsO7uOnL1FD9yxApM3Dtm7/StEmFjKWumA5X+PZWKE/N8khzFGhR
         T8jcQBKDlC/qv6aED9YeDMjU9ZKA6PNwnDe5fkFH3uzEnIgp220JNjjo7aOhokJKMwcL
         opzShx8LK0DWh0Ikio96glMes43UxPZpJB88eTe/2Laytc/WT1s7rEuecMFdwVpWpGWU
         CpJyAaDSdKvTAjwSBf4MENzSaPnEVaOkuuKRfJdRL+IK70PpFFMdBfNmFF3ZxJpGN207
         sydg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415608; x=1798020408;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=;
        b=wFolp8aOYnGIswfbfCID2BigJNEtvQKwiLKcJL75Y0EA2uXyIVYcbZKTujHbBfF8nx
         pDQHuMX9drZKiZoABBgU60IIl4t2+7nx5bn8kYgVvtKzDKC3WYC9KrNxCXzAGH4giihy
         R/bd2y3If87WXlsDdfv0+8JAv71kGwWYrh7ognPYh6Snt2rtNjLGSpUOeHSqtMmkqr6h
         b8TaoiShOvYt+DP9ff6gRW8pmijmGUbu7sIAqqUurzTRH1xh7ZBc0ZxcFtqb3tpIE/zg
         QFOn7a3BcXLGLpIqF0ssas2AD0EZDmIJympQGF/Gansx3DA/YY9Hlxou6mLTWM01+DzT
         MBHw==
X-Forwarded-Encrypted: i=1; AL+hErGoSwjGfVHh7QLzNO7e9KbQ8EZDbeu44lzOW4+eJMhMc4HBG2dD9stCMt8lPaxe/uGKIcRXUoFGV1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgc4TVOlX7h3gnCwFuABrPaqIAqupqmcIXYBhq3IkmTWleLiur
	S2lbFkVzY1PURPNFyhpST0H7dgMsOrXLZMzFQpORLNpDcTvZtUNt0mGBsPPQTbf9y1mbttavSdn
	8kFCMxOgfRZbj1qL65j+8JjPlppDBP/1AulP6OKZzW7mIXf2ZCK3u5/C62FcR0AM=
X-Gm-Gg: AZFdTZdShB0OsJc6ggPIoIKH0CMt47+RKlpfrlcOH+9pDsMpQKhl/ikuuaF38wEuaid
	cyq0ApZLPxaJTYxqUWpwWLOhnNcGwm5zw5zjPrMD8oyp+UrRKku2pHCxL2hdlRzY3JEQJzZf3wq
	YOI8QShOnrFSPq0Ltllhw7HBSDsITtKBL42VPNxpkbzqe0wYZaHnwFfpbi03VkptGWjz19RXWod
	+n5Y6Wa0ZLWAKePpMoZl+xSINYiFJ3xdnAfhweaZgjQnkocaOJKKaJME20p526Y9+4hw/rdaPM0
	dzQyq3PKtTdnXsdrw1PtsNsZXic4GNHQ8+DbFQYmPkEsglOcrM4qfMtaNVKLSC23i8HyDQkRg8t
	g3zGzZvJhsE/VXcAbl96TYNYun9gpdH+nbDb7ZrPYLaP208um9Y8njjyPTt4eHRWCrwEdiu3oPD
	7Qi5GPKA==
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr30294911cf.2.1797415607786;
        Wed, 16 Dec 2026 02:06:47 -0800 (PST)
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr30294531cf.2.1797415607296;
        Wed, 16 Dec 2026 02:06:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm65829266b.10.2026.12.16.02.06.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:06:46 -0800 (PST)
Message-ID: <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:06:44 +0100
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
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration
 fails
To: Jesse Casco <jesse.casco@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261110173354.41274-1-jesse.casco@gmail.com>
 <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
 <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: n3EsewpSa19pXDHRgxu8W-dgl7_hxm90
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b2262b8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=WLS6fPI_9E_TmTtwIuIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: n3EsewpSa19pXDHRgxu8W-dgl7_hxm90
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX3H0XuJaUUvPb
 VF2ZddmM7RQE3Kr2ZaP+o1hFCGnquoqFOVeRgoRm3hZFuvCF+/zg9R+vIM3Qs7lXVtZMZH20ixW
 3+fkC+CfbGWwlbq4LtzWwhD4QrSP2pc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXzvTALhuE6mbL
 FfEWUuiOpb9nV6y3J0KbOPNPK4RbQb7/NphoNSPoFmoqjV9XMcnlmtQyII+FEG/fVtfZHTE0UdP
 o7EQcYkL8u9Adb/Cq73vMksa75ErDHHaOBzkoSPyMo48Di+kx0SktR9sxAEiCLm0Ml9IaM1hv9B
 o3hXeuWs/XRdLbDOJFa+vWSAWCb2AgGuq4RmSyWwG8eWv9fUP6uON0PhIYnjpNgS54a+wB6tRf9
 jXvJfYTmJIPsvkNBZpR6sUxRqNNvBwEN5vRJ9unazTMgt1EjKvF3l88Lyt7YvyMqoaotLPyLeog
 SDh4HiE1z6vKHyRdzCj3GVdQHX6xQZn5gchZosKjIwTrx3YlWs067IP9BvUFZST/8z0rwqmPIWW
 hiPMj9ekeaeIZrOhJiS8q+mXmKO3Sktnk7rdThxATSYhCzBmPTyY17RlYlK6TXrzcbmZZzY14+P
 uXJ3xp2+Kpx8nEbc0kQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/12/26 12:15 AM, Jesse Casco wrote:
> On Fri, Dec 11, 2026 at 05:05:02PM +0100, Konrad Dybcio wrote:
>> Do you think we could introduce a devm_pm_genpd_init() instead?
> 
> Yes, though provider and subdomain removal still have to run ahead of
> pm_genpd_remove(), and a new pmdomain helper wouldn't be suitable for
> stable. Happy to send that as a follow-up if you want this fix in
> first, or I can spin a v2 with devm_pm_genpd_init() instead.

Stable kernels are more or less a thing of the past given the LLM
advancements, so I don't think we should spend time on that.

Plus this is a very rare path that requires something else to be
broken.

Konrad
