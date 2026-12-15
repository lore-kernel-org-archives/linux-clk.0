Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355662;
	b=T+b2/xDmRyY8czrm+h/52yA46+KAta9XJveJZKkGwToimTxwyiamzfpTw26SnVrtzBYZ
	 6QqEHVrZWfynHCOSC86Dw4FGaD3UKbQLoD4f4ayKxieG43WWztUcadkD5T0Xg/TVXuFAV
	 CLegF4GT+wHGtRAXEmMsnmso5m14q8VDu6gsusa8Gx4p0sZgwxb7WVF5uuC3wXrwARJ8r
	 /LaIO948Td6La3i2iV5HlwG+4xA3jQi3Op4bPQXU+OdRnOSFdCSKlj6LVfXJL2Qii6EFG
	 ro/clQSk3nHA5z8rR0LYO8agzzbFTFOBGqL/RZfCHVtZ4pIk+aX62DmFgB9a5qG8zuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
	b=DGNT7c4WDKuSZcWC7XBUQ4Y2JuxPlOYpPCK79n8ex3HD+j2eEizU7LJokGWErGulMS4J
	 Xp9VXxKivV7Jw34DqZ3XFWf2h5d9VjBa/sk72SuziIAWyzrD6etCIobX/HO/pZm45LxDQ
	 mcS9FCxXiHzSGi070+qKalcyOkUT6lOxQEZ3/tx2/n1QTQdXeDLVK19RLwBn7etvMfVAm
	 EZAf5qWfNS8ORRk1pcLb1Ikvn2uUfssINVmHcOrt0gx92NCQIVGkgQmMpO1V4Vk5kq8Re
	 kO9pFAVfoGNHjj4f+3hn7VKU0WCspYlA11U/vmzbvzIAWxmcgVjdoxPsqz3ptggqllA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IUFHYoPX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PpqmccW+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65070606A327
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65070606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IUFHYoPX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PpqmccW+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxcng3730636
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:27:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=; b=IUFHYoPXv2KKVRsH
	wYgIsdMOshUvPwASGQkcxuHDs1JXoZRfj2ek9AJO7MUDMjZ2ALeVKDE/M5QesHdd
	zDpzCpdfuJTWeLdEAlFgWUDqxdtxCiOBAwlE3hSAng1B6l8aLLIHL05ZpYia4xzM
	GGkZ9CZH5DHgwHN/IlEvUnuZ4s8tHm4tWp1R395OJJjLaj8WAZ/VTRR0X1zkxTxQ
	OGaoVgbejCeVNM3krED3Xgw5nPJPwSYEODW61UVGbnlPmjGd/MAss+cXa8Z07yKZ
	gtMje2PiklWCcZd179sWZvwdTezFVFcTqcy6Ud0EWZB/G/FGjXQN5GBJHvuhzyKK
	t2VLRA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2kj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:27:40 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0282786c5so79708e0c.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797355660; x=1797960460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=PpqmccW+vCx/WTDaFV9YM1O2zU2LHP9LBpj5THI5nSIm2QCj80Vd/8/bpj4WHCV2QT
         IjY/Dw9GTwWEJ+Epc1pjw4zEV24uejyt0H3EAioGezpFV00YDhTbRul3/gyDhr2KiYWj
         0nSbau9yw+TYYFsEh6VyJ95eQIG+T02lD92C2DEFbq0vyfDPnWY25I3giax5SzQKrix9
         Ye/H7R00i3D91GBPtu6TaZxZlwzaLOaBSfPdUx0IQycYvKr9Jy1I/qWYDPuj9fjtjiaE
         /pz4xeuaAMZo3vFlFZnirp5XN/2CI8wLJ0ae0D3oPV6n6uOMSl3sAPdX61eDCGCt97w3
         t5+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355660; x=1797960460;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=G9+vQWQfrh4RluBsW8DGBsvoo8UeD3oyxzZsQ1jsfjAKQgxDARj4IQ7dEAp4xK+4Z1
         6jROhS4yyLKcLz/QOgXHG/97nXrtY20H0GZNRP/TNvrTVAHR4lV2FPc33HrvnUbq+tei
         63OrlOhUgkjfeYb2Y4DaMIppG8Ka2HZDDAENU9ZjtLyzYWOlGkG3ROqHxHzcAfoCcTNw
         WL3xOnv/5YWcGaRaO7TrmbdgAu5hLwTmDljw60bRoeeRqNp/1ZbD0nABR+ZDRmbOhr8o
         x9ewO5HWxemrJiUO48vNaQuE4pjt0ZFN5No43I/pD8e3pZnvhc3u975/JJ+6k/Var4IV
         Dn9g==
X-Forwarded-Encrypted: i=1; AL+hErFi1h/KGOi3Za54JvPoGcab6195QLkE2A5i+masZmR0HP1UhiJYO/Xj/8QJLGRTuIb0URQOAaha0Ls=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq65g7k2BT3CM10G/pIiQpeAMrYFNBBQd5wJ0eZb57ZSEuYSCh
	tnm/5DTcCE5jr39g/56rqOZdtnX/1PloW6DcXp1KmXMol7Ri1P+v1EPB46LYY2AGvQi4KdUVNSM
	PXJakD5u+LQ06V8UJ034P/DdBouAtyNstxatx5s+yk+cm4BYjceEPilpfJmImMOs=
X-Gm-Gg: AZFdTZcRoKVB/90RY7KW76EXbePWw40OLOjQPIGzGk00pgDEevFWQAo5eVS09RI2Gjy
	0VL3yzIew2EmnDrI/NMbDwwgLT+EFWa+ElRbmOM0AhikwOX0s5CbLVNEfqhXpgHaqhFiAhNUMY6
	GTTGJFVAuclSZgPsVHkvGts4C3ss8yPyO0g5wAsIdoXU6pzfomuLKy+zRFOk/B7bnLVuBDiQjnK
	jcZhxGm4tp97sPgRQmemxoQFyc7dY4B6HNay92fQSlvyX6lEIu1288cecgtqwxS3h9VnIosi+P/
	efXeeYH37D8Yw0RU3rrdoDyZ92/ubU2P4f9WkO7wEa7EBxxkqgvLk42rJtJumJcA80q4a0q4onZ
	glp9szbRcnjv817g9IR7OeFm9W1a4kaKzu4ZmN29SrFdlYi74y9g9EAOcTmiyBexYuV0bnEg=
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111524137.3.1797355659454;
        Tue, 15 Dec 2026 09:27:39 -0800 (PST)
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111495137.3.1797355658939;
        Tue, 15 Dec 2026 09:27:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm972094a12.5.2026.12.15.09.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:27:37 -0800 (PST)
Message-ID: <b5f9834e-2e28-4083-9b23-e136cada9896@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:27:32 +0100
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
Subject: Re: [PATCH RFC DNM 13/15] thunderbolt: Introduce Qualcomm USB4 router
 driver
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
 <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>
 <20261201083618.GV953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201083618.GV953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfX4SSe3Bs672gK
 hcd5YKK6f2DzlH31d5Mz0cvaMWxX+WPZ8LwPo92/lsk0ySx/cXdSqQvMxsJxCJ8MfQ57+qzDNoJ
 ZiPX+AKm08b5naTGvkdA2UmT6WTBF6Q=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21788c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uDzOEVib7lFyEgTn5WwA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: YvJ8UmMuZqHKkEEyn_iph8TkBE1sWu0j
X-Proofpoint-GUID: YvJ8UmMuZqHKkEEyn_iph8TkBE1sWu0j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfX1jBXxawoWkJn
 YcUxX1ZcvQkrRH6j+KSH6fGTzTBMp5jRLdK9Oyh1kkX+AswZDh6dJHuOOa45SDHt6/gCabhpf/j
 QpGfQTNXDvKu+tb9oGYA1mOQgd3TL0lY6yET1/6JmES4fJjB/WLz9bNiabnfQNvoCBt9Cj8l6ve
 gu23Z8UCvF069awJVu0IbsqmTrntVNWowYbXzPvagewsIkx9zGFy/VYa1C+BvmGTzxGgZ3pHdhV
 oyHPf+WEgd5b5cg5Tx66eV7G+zky8sD3DcEM4EQ96LI3h/svr6ipmZKf6F+HCA0ZexGwfgmGQ2r
 aSrM9wLifDgkdtWLMsOglo1gFzaaK9mPAFZF794UmEAp5XuUsbnRLvSpWhHxXfWbbdXdXAArJn1
 UGj6BxavdJt2ghHSksjT1QT+Dj2sL3xvuWZByDh3ptxBpLNx7E1t5ovlU4rpLyzYqKzqM7oYdrG
 zNjO91Qdcws6+rIw+ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150069

On 12/1/26 9:36 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:42PM +0100, Konrad Dybcio wrote:
>> Introduce a driver for the in-house Qualcomm USB4 router driver.
>> It consists of resource enablement, uC firmware loading and
>> communication, Type-C infrastructure and power state handling.
>>
>> Unlike many other implementations, the power state of both the router
>> and the native protocol controllers has to be manually coordinated,
>> which much of this driver ends up doing.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---

[...]


>> +/* ROUTER_CS registers */
>> +#define ROUTER_CS_CS_1			0x4
>> +#define ROUTER_CS_CS_5			0x14
> 
> CS_CS? And we do have ROUTER_CS alread in tb_regs.h. If these are not the
> same perhaps prefix them QCOM_ or so to avoid confusion?

I know, I know.. The router has >20 register regions, some mixing
either backdoor-access or shadow copies of standard registers with
proprietary tunables and I tried to make *any* sense out of it.

"router_cs" is the name of the region that houses the spec
registers as they are (with the correct r/w semantics etc.)

I named it like this to say "register CS_1 in the ROUTER_CS
space" lacking better ideas.

[...]


>> +/* ROUTER_CONFIG registers */
>> +#define ROUTER_CONFIG_CS_6		0x18
>> + #define CS_6_ROUTER_READY		BIT(24)
>> +#define ROUTER_CONFIG_CS_7		0x1c
>> +#define ROUTER_CONFIG_CS_8		0x20
> 
> Also ROUTER_CONFIG_CS and ROUTER_CS_CS? Its fine if these match the
> datasheet but if you invented them then I suggest rethink the naming so
> that it's not that confusing ;-)

"router_config" is the set of proprietary registers housing a
couple of backdoors to a subset of the spec registers in
router_cs and some impl-specific tunables.

The precise name of this region is ROUTER_CONFIG_PROP, should we
go that route? (pun not indended ;))

[...]

>> +	/* The router alone can't differentiate between physical and logical disconnects */
>> +	FW_CMD_PHYS_DISCONNECT = 0x6,
>> +
>> +	FW_CMD_DEPRECATED	= 0x7,
> 
> This is not used anywhere so drop it (also ditto similar if there are).

This is the only public place where the commands are enumerated,
so I thought it would be good to plug the holes. I can drop it
if you prefer.

[...]


>> +	/* The uC is either down, or about to be */
>> +	if (!qcusb4->uc_online) {
>> +		dev_warn_ratelimited(qcusb4->nhi.dev,
>> +				     "Dropping cmd=0x%x arg=0x%x, the uC is not running\n",
>> +				     msg, args);
> 
> Does this happen how often? Is ratelimited needed? Maybe this can be debug
> instead or drop completely?

This is mostly a defense against the system being in a messed
up state.. I'll drop the ratelimit but keep the warn, as I
foresee the PM flows breaking a nonzero amount of times in the
future..

[...]


>> +	if (!qcusb4->fw_ev_rb_base || !qcusb4->fw_ev_ring_size) {
> 
> How this can happen BTW?

The former can't right now I think, the latter may with a
rogue/broken firmware, but I can check for that earlier.

[...]

>> +	if (next_entry_index >= qcusb4->fw_ev_total_entry_num) {
>> +		dev_err_ratelimited(dev, "Invalid FW event index %u/%u\n",
>> +				    next_entry_index, qcusb4->fw_ev_total_entry_num);
> 
> Same question about the ratelimit here. Seems it is common to get invalid
> events from the FW?

No, i can drop the ratelimit but prefer to keep the defensive
check itself since it's externally sourced data after all

Obviously ack to all the other comments

Konrad
