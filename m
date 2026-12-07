Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662450;
	b=QSrIDzQMfMA1o0nBhHLY4GeLa8htVNZfR4MXBwRTTnJGHb0j+D3krMA4N0wqHo9tGlem
	 87S6UPMOrRaAIMPNfFvVyx0MGiaIrAnZDl3gHd0LTl4UJ2tIzxZxLh1IVZt0YyViwD1W0
	 zaqhfAhkAlXMm9jjuYCuHTvtsbvVQ4xMOQU1zwDLN3VfJCEAt3JqXFUq+QfqHkQ5WBP0T
	 dBenSYSC/4I0Kbb57m2nHUHzGlAz4IFZMjtf8j8gLqw41fGMwU29s+zAL/aLjQytczMUY
	 dAJ7TtWJg0ROJ+GYaFj217YMUYlD4QbY29tFWkAoBq03LMiuG6yHpdcAx/wnjSPu5vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
	b=tsfO7mHzxx1nKtoX9MOQ8Z8SiGhG85Jvqc6EVR2ZQaeOcqFqGHZ/0Th6Npp/pg9yR/E+
	 KPZGDZfui7LhuJ6Us1P8cu/2UT6fblr3xXwwUs0nHa/Iuww8q/KfN4KaJKfwfYkgjkamO
	 OJNEbyCPNbMMWPYsjLa9WFOgnLDjC9TUQjITYE7GveT6I1IyJseYUSaq06i8Ez0XMrSv0
	 Nk/irB/B5ZLi6gjiST0uuq/AzTCOb8pi3xslt+pwtgZTRFzlnhYH8eklmh9OEPVlOpDvc
	 +OaNJwbUtioeU6r/1FKr4rhkxUczswfrEC+G/prSsnfWnf5BqLjSVb4R5bGXVCPX4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB869606A31F
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB869606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GWS4M888617
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 16:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=; b=ATcxor9lwJGwZK9J
	2nxzcyv+dP7beJkZ4gF2Zz98Nu/g9vYL8Dh9AgkEW9yt7393XBGk/CrvZsbo4ZDZ
	UujqqL/AsF3Trr8w2x7qdNHVDHXrm8876Une3I5hZZoK+l7ezdp7c58kHTSVe7xk
	oRn/Wm59Rgz5uj1WrcmeYCyLo+GOWR6o4wTbIG0OMof8wt78DKswb4qFKQ2/4Lbn
	f34kD18nBzLRT7q5FNDyHyCtgRi1dAL7cY3R3RFtTzir6oYshDZq+MtSlitRjqS1
	S0IJSisY9/zSVumS4xnE/MNwS3CR5AXi8F+SDck6WS/K0BAPwcLjYKTJxdY1Bxl9
	YVipTw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8huh6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 16:54:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c41fc3cso6980541cf.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662448; x=1797267248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=gAy6RAYrSUyq1BPhCaqegSAgSttD8/KQlXUTzBcDnwS6wRww1jHpNOJBbt4zpwGvl6
         KIkHN30xPhUiQzXJtWRoIt4pbLaFwWIa+GjNyW+kdXpKwKspHyMWaj0Xwa3DXUcdjTqR
         IYOrHSwQuwF3bD8ZaZBfK9dMg9HvoB+ea5/SfnOX3GbD+RjyaYnMSTCP3Eu+q5/TIdQH
         c6P67VM7B6ny5aOGVSys3Bhqu6KZ74lmJNIEk07avE0gMQGasAk7JILc2jja4NYGadcP
         Qao5oubgLncTbDANnuWt88WkaTSAEsmqnK5SSsvWtpCVzuiUeAK0+tacboPXPBn/mpsy
         us6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662448; x=1797267248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=WLFxWG85PQgacY7OJ3Fx244c3C8Mi6919C/Nw+JYcBchxYm4Ku+v25hIOSFS7xFu5N
         0GM2U3gDqKykYOQLPACe7UPOAtLye/GGIn+9Sv7t/SOX+u7FW/tf7Mx9xecg4Tz3nEvI
         MejT04Spv3NTObZNhJHJzu/9pdNqAY2245KxCO2voZR7dzKK+I1byplZlDTidQnluUPj
         c8Axpcvd6Zz3oHeP9qSPCrAzRCntVWMLwpkgjcV+39mhcthD/IYe7tp40T+40ACrBYmW
         dIhk68mLb4czi14FEpMKKyL9NVjZnEIWPj6I0WrDTqN4vi9P+M8XCxGm7G7SR/h05Ptm
         a+pg==
X-Forwarded-Encrypted: i=1; AL+hErHyS8obzqSk/n0I6PlR0jo4og0bZSxWWtvNlKEokZtrbTUZ216Z70qablgFOkK869yeTzHwZmWFXyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/xSt+LgAWg7KjgQf580Ev8+Wi5YnQ19kGrCnTvLsdl18aiH2U
	yxIPr/qeMy7t5hDaftgWU1v+s2dsknCfiP3mdd2Ob8SxSuoEEmgwKYTXTq+4yV56/8RrKiL36nR
	YD3FJJ5skgQbg5MhpHLTL4UEcESBYp2YABMq4OLyYEE1dZ9AU1xcv7uaH9/6BUm0=
X-Gm-Gg: AZFdTZefQpK7MNKmaHGMgJjgeyzjE+9MQ0/KMN0mQkR6g5MmJ6ATINfJA1l5gw7kvmp
	vK3OtTWtmWfxpvLacziFPHNtMx8YUAlNKPbtL3Q3TtSlxuhR5ilY2ix1TNH3C+DQj618d0p9dzg
	W3OehuHWT1xjjGYeXoloGfR8o9oMt7S+0uaHYOWzcDc3e9qiyZ20yyY1ny3saux7ynXpEM6InEV
	4aOTSgbKwC0f2nbg0Kl9B9bfNaW1f6LRB/gqRYCgrImz0/ouvahPwCZVOFiDgIUH2zzriHKAX84
	nSddwiRIJFladXsZMTMDI1fHKaoM1cPTC1rqbhYQ9U6U+e6sBn6/4LYwP8le+E/nIC3AHmQ32bM
	x4c7X87+5dPyLW7g0OrkqOqKSGRxULd522E2JXNyb7QCSuRJignfJDGmhfNyEA8ujQc/LjA==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96206001cf.3.1796662448121;
        Mon, 07 Dec 2026 08:54:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96205721cf.3.1796662447680;
        Mon, 07 Dec 2026 08:54:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526c34fe9asm387456466b.57.2026.12.07.08.54.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Message-ID: <f2da193f-4dbc-4c22-964e-7855349537a3@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:54:03 +0100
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
Subject: Re: [PATCH RFC DNM 09/15] thunderbolt: nhi: Resume the domain if the
 NHI suspend op fails
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-9-a9b45c69cd38@oss.qualcomm.com>
 <20261201074451.GT953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074451.GT953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX/kU3mefa5MSo
 0stlxZ6JKPJrZRP4auzNsdtkrUwWS68gdxmOfmPH3YdCLcJmdxzbSSGQFO+QNQqYtf7WOeBxEfL
 m1B9vGWqiPkcUj960a1YwRuvSgiPdRE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXzKlLyq2oS+pw
 +mqgfIBoRMB5Bba+LTZ0drywVCzuaDDCR6zV3WXG/0ebhXXFDOfzir2Zgoiolr4d/wJ1q8dvIWi
 KH8S6GFv36zNu7fWTAUQ74wEaK/uy/U4nkEH72ARLZNj8pKoyqhe21GbrnPf1gFM6lryCaoZkJ2
 +SWBF+IllnFJBsr4bD1UUdWjTQeLSofahCC1+NSqWpg3ojw/jhrF0FSNGgrPmIq0qdhY8C1+cBp
 djaVtyrU6/d8JgOJCeHdDTRqRCSZdgj8v8wxQO8kZTheVEaw/1hzV2G+ItGKgKd5zO1oEaeUwtb
 fv+mMr3K67ihv0La2P3vXweqQlxuuYGYA1MsHXxHgADH05V5rD6qrUO65Zew0a2b7CYreCAFpxo
 fd5id3ede/luQ+UVh3+FQBQvOnAFGXnEGOiAuQJrjkQUKbMYSquuVoJ0hSnH27cDSmySEKzMYQt
 eE/eOSJbhs9CcGL9KgA==
X-Proofpoint-GUID: tXMhwv1xUxeZFu9HWqW_c9XmyVu389JI
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16e4b1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=zsFhGrHt0Tu_1ruGWhUA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: tXMhwv1xUxeZFu9HWqW_c9XmyVu389JI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

On 12/1/26 8:44 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:38PM +0100, Konrad Dybcio wrote:
>> nhi_suspend_noirq() and nhi_runtime_suspend() suspend the domain first
>> and then call the NHI specific suspend op. If that op fails, the error
>> is returned with the domain still suspended. The control channel is
>> stopped and the switches are marked as suspended, but the PM core
> 
> routers
> 
> Note once the domain sleep is started, there is no way going back until it
> enters sleep.
> 
>> treats the device as active: it does not call resume_noirq for a device
>> whose suspend_noirq failed, nor runtime_resume after a failed
>> runtime_suspend. Nothing ever resumes the domain. Hotplug and config
>> space accesses stop working, and the next runtime suspend attempt
>> suspends an already suspended domain.
>>
>> This happens on Qualcomm USB4 routers whenever the router firmware does
>> not acknowledge the sleep request in time. The op then returns -EBUSY
>> with the router still up.
> 
> Is there a reason why the firmware does not ack it in time?

Mostly PEBKAC. I think we can drop it.

Konrad
