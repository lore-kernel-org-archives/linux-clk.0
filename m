Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515952;
	b=bdbYsUe/wq83xat3N77aaroIn739d+O2A2om1FSS5eQWBO1HIFucFeq1SdWEhBNmDEud
	 aGZ2ERq8A9l1sd50KU/58W/QKDEvSCC3oteLmZofrEDkKyJKPL4fbsVBWuquNCQdbsrU6
	 fvt6cr03sJI/N7tE0Pw0c6VB1/udOIvu1hJVLFIoWxQHFkLgRZ9Kl72XRB4U2QnUM5ShJ
	 R/hX+vJCWYWS3bWiiGSyzkOUOqpd7rxsgV6JZo/9gUMCbgkXw6CsdJXf9kmQ4FLRYBDmA
	 /XsPrpRU2e3MD17ZL85m/717RLR/1I8kSwvtNIJeUX2JJ+MuCwEPAkI6/u5FHSy3DHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=;
	b=F3bPlAUPhDjDiYNgqiU+mA6IU9ZhK+Kymb1j+/bx9WWnOM794e1zdJAM0C3tJuTh4d3c
	 b/akwSyBa0g48FzrvdtCEUC/eNnbyuBf9wdtMqxXVy08CspqgjXqs7vErpboO125ck/0d
	 ISZSlaunwrjr1duDpnWvZXc31U0SnL7R2mJV0AJ+q48GzWXdnOuoAd2b/vLs8rxinDtNQ
	 TRWqX3sCugoN4WacME9CZriK6Pzl96TO8B++t4o0412Mzm9fKnWfNx8vDWuPP/FVtpvcn
	 /YIqMGxR7aAgpSm5SpALkkma/txEYU1GJBwgsRJHjOaaPslflPuKgcBC4hq+rf3oNNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFO7PkmU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWQCkyZd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3F9606A334
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFO7PkmU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWQCkyZd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXgS1937727
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:59:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=; b=KFO7PkmUjC6/hJHS
	dEKVbv2F4WVy9ZFi9v6tvS5hNiXWC6+M88GiwweF2tMgp7Lmt0ITmhinhK1Qu59s
	D6wT7bJJlUmAALHTNTgbw16aBA7Zctvf74JEOuKO+l0Ay45x18O0Mi/7hJ9KJU1H
	xXIg3ahE2vDlRlfLs6ZV/Qf5qw1zuqbJl/WolQYtdKuPVInB85CX1JliMaFqo+0w
	q5kwbu20YW7LKobXnAg4F9sT9keacox1111o3KP+NlLIHL+R3UCAkthVu57XYrWp
	uL1zOfvqGuaz/VIz5HcF59imI4qRVJAEbe2COKtRwwgdtM/mQJjZWcHMKK7+/nMm
	bTUlKA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsw3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:59:03 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so26166137.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515943; x=1798120743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=;
        b=FWQCkyZdeTFf6Pn0H/6Q3OBK1yd803rO0afVpakrTQZKN9HUmmSldAjMupmpfKJv22
         CWPRmMtmNmCOtq8zQvNirm+ZDJhmoiL6C3+Bj2wy7gNvnTnEzlvJggieNkJA3PhF+YJ2
         QpafPgWxBmDV2/YZyAoViopx90Oie07ldOfmdSsQJUFBmSuTcbOcOAfHMugWqQxgGyLL
         73mqVb6QNOugwHn6FJZZ6y0kZjHO8ASCtgVTk3giXtbisPbqqWl0TASQ72RrVL9BxSpG
         aRFNvDo4EHDgAXHBvoXJicF87pfyFnWOUlFirtn9PgtvygS0DGvqBx3PSm5boYxGFuRI
         Qmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515943; x=1798120743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=;
        b=zHe9iFWs37j9jG56LPiX3l0yV3IqwzJOFaLhvX2z5R+0jLGnaYuMjUc2DS0nHAcqVx
         T9xyA3OtV+QMDzIX7gXUmAo5W1kCSvURgOij/Vsl4NFU7ZodTM7RPOMwybqm7a3mKUsy
         sqa92UTd+s0WhcZDkrtDHl+g2+emgA9q2y50ybBbGJlqwQUR2fhHrk5waWSS/HKnrzHA
         44FxOlz1bB7TSrNoxcWuDB3m69Ndl3ZeEFUvBxHut/Wr6MjGiMJjXfrtL2KSmFd0C1Hm
         IMB1CDeT83dQqbE/3dvkzEhfItiDKO+cSo9zXl4DLEnWXkK6fdmMdcuDWmW+q/qMfwDd
         IUwA==
X-Forwarded-Encrypted: i=1; AL+hErGRPWz7ybI/j5SzVU9sRiOKlMc2xVWCle3k+4uFsiv88f8lUTFsQpY7oj+WewYUFqqnkkIRXI54vrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzgARAUFghm/TA7e6/4K2EMRYd3eLy33Vv1xlUhbk+s+nZxlcU
	md/ZwbAcH1mCEcffy3WkW8wMYReLgp2JSwUhY4CQcVhj43TaJP+Hi8G4CEaJxb8tmC/kQ7kGxAr
	Q4J+OcXWX8NkUnCVan/Htj8UKJurhNu3HBiaJ+Qep8J0eAzp5J1PsMz9R0rklPic=
X-Gm-Gg: AZFdTZdvhQpkJ7eLMR3ht59jAI5cwBiJs961/MuoQYuBjW7EMXl5VsQNuw26iZtPuYc
	YFNg6nIYTirE4NBJAGbb7phpoKUnZQvCQRTGHJmDgfWa/niIS1vrdan7ljiytaji0FIJxEycvnH
	gXOQ0xlUes8hxtSVBR19k6eb/gyw+pFRab3AJSFg5w9pIELy8oINVhvFcgsxBOvmxLniwFtk5iG
	isExKKE9m3QdSXjiF6CfuDnixq+31vjmn7mvnnh5wPpKaE5PcMyvCdH/uiYeMQ2YzzVRTwrD036
	KFHgv5cSsro6CFYCN8MxBFUYqxOFhKrfDnJY6ePG7RjHlhaT502gX5Kvcfr0H/wO+Tk4UNJbuhK
	Z80R6K7ddCrp6ES4JIQBSy1vlSWEPVuUd1Ou0na9RFHfaDanQuhgNYlMlTsOw2WRZLbXf0sqcZy
	6ugpkbjg==
X-Received: by 2002:a05:6102:cf:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dd6c1cb688mr631735137.3.1797515943343;
        Thu, 17 Dec 2026 05:59:03 -0800 (PST)
X-Received: by 2002:a05:6102:cf:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dd6c1cb688mr631729137.3.1797515942875;
        Thu, 17 Dec 2026 05:59:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm2862470a12.7.2026.12.17.05.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:59:02 -0800 (PST)
Message-ID: <388b58c1-dbee-47d5-9500-7280ec3413a8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:58:58 +0100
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
Subject: Re: [PATCH 2/7] media: venus: add a bandwidth table for MSM8996
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-2-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-2-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23eaa8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=SX-As-Oi-6HoLnfUIzoA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: JIbjGPHvUsAL3Q_elNhPhhaZJN-2zCep
X-Proofpoint-GUID: JIbjGPHvUsAL3Q_elNhPhhaZJN-2zCep
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX8g9BKuDAazBb
 rtnJhEgyBEmqfAC24+BpOps/jSz7d9BXOBUd/R08CzlM41W0H9cNkaafqWiPgMUBjlIUKuz87Zj
 cIiDVjy0w0bGds7pSs00ZQji2PqOQcG/4W9xdrTC88gc02L3eYv2h8kfnI03QaUOC8Qf76s3O4h
 sEp+JTNlcCtUOvs3bD5SEBZUg7q+zqln1Sm/5A5cqFEUtgjYk7Qq2ob4dXDcnFEBNOrPCWJa6tm
 p7PNMwC/AKb2jUEzDJQLGrXSV7DmdJ5PWdBraJh40PfoX2D/3BILkyoeXi53GaW6bx87+RdzW4c
 +BmLJOdRksFCWOqhpq7myWummBogS5cNZ5go4jkhRGT9ICynyCjC+f1cXqfd/OWMsXffVtPrV9J
 hMYjplCNb6rV81Gy2hVBwyAi/f1uxacmG4vp3HJERRJ5Mtb8tGI+Tyk2uE2aYNKd0Z4XralglAE
 pG+lDkWtpfHze7BdWpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX0fbYF3DJL4Dd
 b2spqRtru4v0mTMYKJa6Hr3TFB99Ln6ylQBKSIHU//LkRq0fKZlkI9/Q55rHWT4xQx4qwM2AM+H
 q1viT+AfGll6NzPMw8Ed7BbCJjQ1c5s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
> load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
> That floor is not merely low, it is a regression against the vote the
> driver has already made: venus_runtime_resume() requests
> kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
> called from vdec_start_capture() just before decoding starts - drops the
> "video-mem" path back to a twentieth of that, where it stays for the
> whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.
> 
> Add a decoder bandwidth table.  The values were computed by running the
> downstream msm-vidc-ddr dynamic bus governor
> (drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
> msm-3.18 vendor tree, which is the tree matching this SoC) over the
> operating points below.  Two adjustments were made for upstream: the
> model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
> VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
> and the DPB/OPB split was described as the driver actually configures it
> - a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
> below.  As a cross-check the same harness reproduces the 1920x1088 rows
> of the existing sdm845 table to within 2%.
> 
> No encoder table is added: the governor's encoder model does not produce
> usable numbers at 4K with the VMEM size set to zero, and an absent table
> leaves encoding exactly as it behaves today.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/venus/core.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
> index ffd77236e367..ea2de71ebf8f 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -800,6 +800,13 @@ static const struct freq_tbl msm8996_freq_table[] = {
>  	{  108000,  75000000 },	/* 720p @ 30 */
>  };
>  
> +static const struct bw_tbl msm8996_bw_table_dec[] = {
> +	{ 2073600, 5368000, 0, 6845000, 0 },	/* 4096x2160@60 */
> +	{ 1036800, 2711000, 0, 3450000, 0 },	/* 4096x2160@30 */
> +	{  489600, 1292000, 0, 1412000, 0 },	/* 1920x1088@60 */
> +	{  244800,  658000, 0,  717000, 0 },	/* 1920x1088@30 */
> +};

Looking at msm-3.18, my clanker suggests:

{ 2073600, 3388000, 0, 3388000, 0 },	/* 4096x2160@60, clamped to venus-ddr max */

Konrad
