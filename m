Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662890;
	b=Ck8Dam244MxR2miT6vu9txAcyKC9Csr4hyKeQQj/Y04NMYBQffMMc58bmmGUH9pBaG4/
	 fiS9UtcwH4QiPJvljd+5NbYn2vO+cqi9E8QNNMnObzNDWgi27k/j7jEHNE2S9Shvn8YL7
	 6ujhIQiEYl0wNbM68ICmhjIMcBCeqO61F8nStiZZhN8+OQ7/rM8J7Ahh03n6nbv6Il86v
	 u+m+jZx6hA4kB/vRbvTfLHJF2pX9a1LSf+yW/PfN9lElMgIbyZPjtpMGZgtBIOGVwi/+L
	 9MMTZIsCXQzebX9ScgwUnU9R8nVvXHrSYuVmAx/59bzRTwXa7Omfj7MBvauDViYK7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
	b=u8ebf0cYkDLsSVDDeKc3NfqtK1i6hBNHk4WkIni2SankMQqJxucvl6LSsbCXORxAzmM8
	 zLfUkCNy6qZp06gcudjJEdN+p48zj5R3EvMssxMGdC7ajYZ2/iT7nfNTPRvjnnM1JlS/+
	 BEWH+rJMReMsF+zJiuVq1+V8UIh8ZhutBVVrYotF7I5WfhpgNby7OiqHnWfFWIz78Ox0D
	 W3uQclNJ+ZVWAsdJAcZJCBs8G0wrJfA17VcRvZ0hrr9n50JNe0tp8GiFge2LbXreBBkn3
	 +Nm+Fsq3LtV8+1lnuNc7XPVzuDiRJEeJJGSII89paEu76+to5ZzdK4vi0qjjqF1jZBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eeVj77JR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdExAU2B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15574606A333
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 17:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15574606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eeVj77JR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdExAU2B
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVv3w887511
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 17:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=; b=eeVj77JRzJB9318L
	bcDFzKEid0misgdeLlTc/MsVhB/X0loLj880xSSVAQD+CpjuLGe9GfGpIvqCj85u
	ECsSEtcIgKzn3Sxkxp90xJHbnGnYwHXMx/a6Ao5eDA5mqJDU9JfQYCqjRS8d1vLG
	N52wbmrIMG1UnO3dagEsjuzSayGgCnl4dB5MR5I/zm6ASy2cGRfoLVvM6CUMgB9Z
	0DcYtSq850Bf022e/s6yiu+DtSd4aNOEMhPOHm0RVYHbpi5H4yL2KXj/ZMgyaVkX
	5Pv39bqu3NKJQchz5C/l8uScXy3NwxiKToHCSNkT9Ep7uaibRLk2W8aXMA65+w+F
	OpOwqQ==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8hvhf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 17:01:27 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57f5e0b92b7so232385b6e.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 09:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662887; x=1797267687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=cdExAU2BgXHPzz+wLde6ZByjwXQ4nRcbH0L4Jzni572yf+KSTbsek5egtzuPKJVPDT
         JupS4lw3lvbb6Ro2fAWMW47NzC8nznZDp2LuMtzEltXwfThUCmSkSPiVmJx/xY0BcxeI
         FAU/NtPtjy0u/VZCf9ygwskEQFI7iM1MQMYDH/728KkfkNTyVtNG+NEB5bNr6BB05+5p
         HXXDhF1AkiIaMvg5PxnEIZGTDvfw7HvS2O8N9K2jORdLoq3n4XoNu16jmuvO95aJJCjd
         C6Fe5FVaB70S2TeQV4uWRDbrxksmkiYpzLAkQBGeeqj65iYNBRYhcrtLgEpp4HLaqOHb
         R5Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662887; x=1797267687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=dVyGnaMS5bsNaptU/iVvjF36dB+W77/qm67gogXBkrQgJ0CrFQUyleLX1x3fj2bqvZ
         ZE7R9woH42UgP6sCIsDRStzQrdITuZ3Na0oFY/fhgvhBrvouwmRqRp3nmsrQRZNauXyD
         KTMB0QRAZiy85ZjfUwt+OHfJmdHxJyWOpXfXIwAw4/L12onE205nIxdo9Igu6QMkRG/y
         6DEQ8+C48y+cTCE8QkGbzaOzLbfJK9VLFfg4G4kygQp71cMg5I470A5vomo1mS03QOoe
         fIaZB1vBn/i/LBe8jrpj1AjaQRlkKj3MEhIfcocis/G10FRmAt6fAu8TRZYRNv3tHOEw
         MF4Q==
X-Forwarded-Encrypted: i=1; AL+hErFWHUQklUmregdDsdoe8Y30tOZ44lCNajMxxrLRVPnw/2nsuWfzQjnikGcfVJrnLIQFiA7drTvQ3rQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lr9HkQP37NZkBBJ1hVWOqsG82LJY8MqRIWr+zB/P+Ihj2ub01
	/rUJyoLn2Z9lg42QLlQLMVZUU59UxCwg5DpCGvu8kUVlMF1q5PHxNvg5ixtzIhtGfa3lYChycej
	Y9L0diMnyXT9BtKd4TukqF3HUifeRAAdpZp+PvuLePLHYCV4w95BA8Y5L5ID8pUg=
X-Gm-Gg: AZFdTZfB5UKRLR/+/NT7T3KcOVNux5qHc8mLFHcwSbbLQhPYVJbK6PATjGUQxHSdgE/
	lKaLdXi+m8GMZooPHozfSUkrsBzn4/mBBQ5xPcW2eYO2cHiLDv9A7tmU9dwuFsx8iyMPo3HX2VW
	op4BNXJFMWrnqib/vO7gBX6xUkD0LrG5+Iap54c380wVZLqFSXpKkRWa4fbGc3Zp7A6hrNh8Zph
	WYEd904eTGVDc8TmNENx+Kov5EFJRuvq9P1np2kY9EnjcIceUzS2UNkDBm8yOvjYABF9l2/B531
	hGJR8Xl0IYPiTV2dMkjs+Em/2YQVTmUzyMIZIl3xH3fqZI3k/bULFEDfCFwvMFgLOOdIVRNagqC
	Ou2CwQe3XQQFambp+8mxV7y9glfs8lZkpEGx92P/9/KkmbJyLFRQIILHltJnq8cT024cPRg==
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191510b6e.4.1796662886811;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191389b6e.4.1796662886081;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4a07sm2982516a12.1.2026.12.07.09.01.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:01:24 -0800 (PST)
Message-ID: <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:01:18 +0100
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
Subject: Re: [PATCH RFC DNM 08/15] thunderbolt: nhi: Add pre_switch_suspend
 hook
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
 <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>
 <20261201074132.GS953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074132.GS953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX64dbD/ilBQlL
 k3U2VmcoWgJDMv/YWIAPjQQkhpCRE+Psvcs0/niLZr2bK7HJSlbCv7fwNL5xd9hU0TUfb6fT1VN
 KetWrMGOBSWkuOi+H1Njj9f9Ch9W/z0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX/XSt7QoVB3tb
 LjpG/Yk5L1viHQ9TWmDW8dBgN8szzIDPEgf/ngSloI/xXRNFbGGgNdRaoB02ooESUzWFw+v87D1
 72bd3+rfXSf3w4dGbkYwiZb4S84+O0H4MKo4lsrgaw4p5Cw93Vh9a3dXwZDtI6RFa4/g1Ar1iz3
 dh74/KQ3+0dv8QX8UTb9EQV2GTldkZ3bW/ydhM/JAfPADv6jv/EPxgrB4+ZGBN/lBV9qpvdWycY
 Pn+6mjxrCgy0pfT9iJFWEBVmhJsZC9I/HRws9p74xPEboWYIQw1RJrC7Trf+EdRZbM8kzqA5Dfq
 PDSJx9ZP6DHZl5TPHL1mPYrsED6MbjABL9Mdv7rReIeLBsR1kDog1QMxAkdGTJxzX5Q4y+rK5+P
 UUqECCj9DkbLf08zz4anya/jJctMom2kKHpwIObcDE0nXinaZZ9xxiqSPV+dRHUgjY0Y8FlerQU
 Fuzlw+4XUg28To0NeBA==
X-Proofpoint-GUID: P0IOEwbJV-SWH8Ccg_wabuCNhuVIvrjP
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16e667 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=huGu2ohtBsDwyC7offUA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-ORIG-GUID: P0IOEwbJV-SWH8Ccg_wabuCNhuVIvrjP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

On 12/1/26 8:41 AM, Mika Westerberg wrote:
> On Tue, Nov 24, 2026 at 09:01:37PM +0100, Konrad Dybcio wrote:
>> The Qualcomm router firmware requires a three-way handshake during its
>> suspend routines as the OS writes the SLP bit to a connected device.
>>
>> Add a hook right beforehand to allow synchronizing right as it happens.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>>  drivers/thunderbolt/nhi.h    | 2 ++
>>  drivers/thunderbolt/switch.c | 4 ++++
>>  2 files changed, 6 insertions(+)
>>
>> diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
>> index 71f750451aacae6ca2f8cb37bd8ae7fc5a029818..9bafb84cf60adbdee1f1f083732719e951b88c20 100644
>> --- a/drivers/thunderbolt/nhi.h
>> +++ b/drivers/thunderbolt/nhi.h
>> @@ -53,6 +53,7 @@ extern const struct dev_pm_ops nhi_pm_ops;
>>   * @release_ring_irq: NHI specific interrupt release hook
>>   * @is_present: Whether the device is currently present on the parent bus
>>   * @init_interrupts: NHI specific interrupt initialization hook
>> + * @post_switch_suspend: NHI specific hook to call before suspending a switch
> 
> pre?

Yeah ofc

> Also the tb_nhi_ops starts to look like a collection of random hooks. I
> would really like there to be some logic in it rather that let's put there
> everything.

I think that's what every 'ops' struct trends toward, in general.
In this case it's vaguely "a set of function pointers that the
NHI driver can provide" and I think it doesn't diverge much as
compared to other function tables across "<protocol name>
controller driver" in the kernel

[...]

>> --- a/drivers/thunderbolt/switch.c
>> +++ b/drivers/thunderbolt/switch.c
>> @@ -3660,6 +3660,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)
>>   */
>>  void tb_switch_suspend(struct tb_switch *sw, bool runtime)
>>  {
>> +	struct tb_nhi *nhi = sw->tb->nhi;
> 
> USB4 side should not call into the NHI like this.

This was my immediate idea for how to synchronize this. There's
already a couple other functions (nvm_authenticate(),
tb_switch_add_dma_port()) that do it for the exact same reason,
to get the ops pointer and perform some NHI-specific action
immediately preceding/following some event

Konrad
