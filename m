Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033562;
	b=wIp9l5lUejX1Cw8+VcqnpNRLhusaZmWZPldM07t7tf4Crc9wj2z6QoZVNZE2TA/76+Un
	 Tw4T2J9YLI63OLDUMFJHszkc3ThA8RyOHdx3kfYF4zLrQtyXfnKB2ZLICvAWTDMMAFwIM
	 ZO1bdDckqZV3i5OYr/XcQS2WOZPp3ZwRfIQ62QFfWxQq4bRHbONP2bsmPp4Hq6BBGsBxX
	 YvqS6VaR5jsUp+5mt8Vw28FH9xs+D70UMT0NKmXKpqEIHytln1aAaxi6ifxOhwbnRpjF7
	 4El5ZrY//gbFy3En38ePr1WWz+/ugYNBH9/tEdqDMGFy8qzei3mvC0RoOWT+3QOaDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
	b=dYmHFH8Lu6qFQ/FzX8ouxDdZz371RINjlAl/QqWBm+k68DcuDiGKBBMEpwGaJSce+kDT
	 92dqwEujNEyjA8bzAloamw4waIQ35tYwwiOemwbVYaCE42fMhV5CBTkZG9m3hK2IwB61I
	 RGjX7JPaR/dsm6wdcSrAMdU8sxx8mHCbA/wb6EVQfM4AXz1NBe6X5yMMHyXzl/8hOBHSw
	 KCyXGtBZJVS4eBZVmrtG4o/etK4ggJr3mcOQNbv5r9bu53TaJ6LRv6SS6ltUw5dofBGgh
	 iCSy0UZOl0d/gyANcwcSE+KCrpsal/++s8lEYN5zygmIA8Lx6SwM4o6sfv/AotjTYtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3LTUKbA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5407606A31F
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 13:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5407606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3LTUKbA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCacfK2740665
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 13:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=U3e5Dbj/zqgQNTQLPezCf9ZK
	b6zxL7GCfL5fecP3dEE=; b=OU3czHt8NhLqUCTlzmgrtddDshBEbByP3SeBx/kt
	3qsP3tIekYFuczKJXd7FFjTOQ7IOMwRnUb6ouep2PYVMklAfvR7MdF4AHldOPMGm
	Kib9VlOsyeSCKND0ckwuHVuN1EE/iEc0TtRvAosz9jMOVWTfd7+N5KeHGvCRyRf9
	NhrUY07u+or1SSGs9TT9DD3zpGAQ8gKlnaIzHROKFU5XEsjNe4lom0KE/LoTWMd2
	EdRGmqDhxMnJa4d85bRaRXfftdXGNUxxl73xQD4mrRZLwrwG9lEOR4vrYKLW5fzD
	E3enikSjw+ir76w+ELL5+SUx8UlSnwXhyMLs0CBXOI1Evg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacbtuu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 13:46:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953c4593936so363229785a.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 05:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798033560; x=1798638360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=N3LTUKbA+ex4ynatxMyxrQdovxrPL3zwZej5jYrySuZHQDaBvh9Upub5pnFVnKRZ6K
         jXodBHl7IkAdDGHU2f/GyNOeeJrCIw2xwxuRxfvzCEe1G6+eAKy+leEuvs6YMBvnB6q+
         cQKA/jHs+ThsyCJt2Wm0pp3LeyM+x0ibnh0pFes1KhP3bsEkAiCXqWclwTWrLiOKKMj3
         KeIitLueLoEnNHwK4QTRZ59GJXXI+3HBt1KQDAegDIKlUHjDs9tZZgdheYNG+CW/gLZB
         muEYc64CTQTbh7dFY88bumuG4aMXt4vRbDViMXjjckBNS8OVuRwPDlL+LTj+JLGAdVL+
         R9vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033560; x=1798638360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=JhrImbTVSg81SB6OnDDMqW9KlpbDAMuLuUE67RT2gvDwAwm+p633kPJkQYc6FvsLh+
         HVpDy1SzqiZ2GwAWCTUFfTdhLdOd8P9hIOqBe1UHNHiFaXE9v30qz+Wj2KkClWEb/QH7
         6bnZuL5SBSxu28iGOU9QJ2hvUC+bGx50fhbawPS5mXdeV2lOZ/hipIzPbKzwNoO1hozf
         53xazoK0Rxhix356DFjepGpgogn9DMjaO2AFgeW6vyXd/n6Q7pFNmOJFs/cR0Vs6qkbM
         t0vlbL1WngMuHdI7NqAZOYNWUizD2bgjL4exaukIksWsTgjydUqSI5ujDv2nicPa4zfI
         l5cg==
X-Forwarded-Encrypted: i=1; AL+hErEdBdDGI2+JpvJD5Z+vIysN/HfxGQzrii8WX0lrKTnupCGXqo8MUEa0PloFotcahK2X4fsTtf6b+aA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqFTUlryG7tOBgePjMvfZNdDfW4IzKwTgVtLfxOvHT74ByxH5N
	LIybWYHNX6mJHjTZ+eVwfGW9yggYeZ6ASDqXw3YqYrIe+N/pcFL4durXmEWH65Xg6oNm9eWDQiG
	KDMd2721rnz3GL4tXOW27TLjdCvRaPUDwkXjSK18RCaoCXaINvBWf1aaRSUUrPB4=
X-Gm-Gg: AZFdTZebSK4T2t53FXyIc4TLR2MsWycZk2D0cIhEpgRxxfiwz6lNv42AKaY7ZCLUEc4
	DMs6SOl1b5s4DUIyZedlf9rFZ3S3h18xWldFUO4ylLLlrhkstMVDA7lYxZPzNEBX7VTl/qnPTsh
	dUrKtkPVN1Q/AY/wZUzEprvpTHmwWGqIjlTPNNBT98QwSYvO6lghqWnn7glPtu7HUkm9VlUoT/H
	9uIO/SRHEcjczEM05e5SmKr6TQ65U/NqKMXTMS83bFjQkxQwwemTsXbWRGVJjh+Xt7Fy6GaM88k
	+fuozy7D6wNmkQ0LeuSTfyCsAYwu7K27Nkq+Z+oDk0lnF+6EtnE6ksP3Iice7grogShJJjXxmbC
	BoUl5QgHwmZFhyIRP0U4g5GHJoWY66nFyMPmkFbM4UrOSegdaMuUDQMtuK640UGp2nWaPsxDEFR
	AsDqlfxl/yWfdXIPlUrP6013yhnt0FoSgOv4A9ncffEbktD0HbiIjFhIQcudzWRECWzmZ6eo56
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007652785a.53.1798033559719;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007647785a.53.1798033559237;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada1c7esm31816711fa.8.2026.12.23.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:45:56 -0800 (PST)
Date: Wed, 23 Dec 2026 15:45:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: EMCP333 <emcp@enser.io>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com,
        joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, ulfh@kernel.org,
        luca.weiss@fairphone.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        m.szczepaniak.000@gmail.com
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on
 MSM8974
Message-ID: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Proofpoint-GUID: JjU_MYIIKZBcy5-tjo7iP1ZJsr8RlM1e
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2bd098 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=URf5bIb_Zgx59AVafXUA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfXw1v45dPgx1vr
 SV5qPmxPjgFeapMTWp54t8Gyt/a3ilQP72VK0XQ8CRyls96oJ+eDbwudreoE7QSZnEdQgFpTvhf
 BYUMiNjPEBmTwkx9HA7wecQbvzHlxAKnnFm+lYnKQiXmIrD+KA9qmW/CgQJcqalAkWUj/dkUdqy
 +KMxb3Ehe9a9NOWsbxGNi+X1vjLJfpxq1EqLhcIwblIc/ugdFnGd6RpCZbdhHD2RiWJWjmL1sNK
 oQ85qtN7SYw5ftgEqwgPr1CKOkdvUDBh2UCio74Sb3z/EsmzNKjEk1oT3uGIweQzIFAezO8ZbmI
 Jb7aKQCX2AEKXfh+XEvQe4ZrpRs9Fnv1X8PVUwKlr8uHPpH2rNjupBqIWnraGbtZaz0PjgJ5cbq
 4740CkwU+YI7HT0j5nWqiEshJA6eXNG2hI92AjzqonQFbXVgBEd+2Tg/hvhN+N3JiPU5Qb9LFBw
 +kmnp2f9ISlkQp/YXXA==
X-Proofpoint-ORIG-GUID: JjU_MYIIKZBcy5-tjo7iP1ZJsr8RlM1e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX2yZE6815Dq4o
 vJXdWThLOkFZjgE/32ciDD3Edfh0zrb1MF3CrEANvq7ELAUEn+/JggGBW37ATvBsJar/fplnr6R
 3g4Sq3BdCABHQyYuA2BD0N1vbw6RkFc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230052

On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> Hi Dmitry,
> 
> I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> with next-20261221, your a3xx CP series v2, the GPU enabled in the
> hammerhead DT, and some unrelated Nexus 5 fixes.

Thanks for the test.

> 
> Display works: the DSI panel comes up with fbcon and a Wayland
> session, and it survives s2idle (with an mdp5 resume fix, sent
> separately).
> 
> The GPU works through its SMMU, but hangs under load. 30 second rounds
> of glmark2-es2-wayland at 800x600:
> 
>   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
>   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
>   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> 
> The GPU SMMU reported faults on two occasions, each followed by a hang
> 3 to 5 s later. The first one:
> 
>   [ 1142.074228] *** fault: iova=         6fefc00, flags=0
>   [ 1142.074285] *** fault: iova=         6df9640, flags=0
>   [ 1144.944635] hangcheck detected gpu lockup rb 0!

Please make sure that you use the latest Mesa, there have been several
important fixes for a3xx in the last few months.

> 
> The other two hangs came within 12 s of the second of these, with no
> new fault. After each recovery, adreno_idle times out:
> 
>   timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682
> 
> Runtime PM seems to make this more likely, but is not required. In
> earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
> 0 of 16 with power/control=on, but another boot with power/control=on
> hung twice without the GPU ever having been runtime suspended.

Interesting, I'll try taking a look.

> 
> I have not found out why the GPU accesses these addresses. I can test
> patches or collect more logs.
> 
> [1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com
> 
> Thanks,
> Erik

-- 
With best wishes
Dmitry
