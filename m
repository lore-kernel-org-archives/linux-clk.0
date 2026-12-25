Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229270;
	b=DvTx3pSBGK9Mnxo98yMGGHwxmfPgi07p40ys9l09+t/9JjWYrqdrqjk7z9NLgVeyJnp4
	 3zCOU/ZE5HY/x9JesAdZNjg2xj+T/24BdXGUszYlpse96KqUQzn2pYgvCEIjMjSUQrGbE
	 Jc1EnIvcV5J0mEutQODgF3jkUQe3YgE06ErGUdP+6UdaFSEvf+azFtinfk1PfPIg5+Oy3
	 QRDmyh5nHuxgeAAAlomnsGfonNyjibo/SxGU/6of+3yC6h/8YACEvhbnfLQtVF177j6Q9
	 TF92X9DgVI3k+tSuIoddTBOENfg+hYnmE5588fbj85rTwwn9s6i3jh2eiJ6rjT+atyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
	b=wdTpgRV3S9+M0EwJCZ9mWq9fJaVAGnMdjWX8WsvoOxJ59oD1R0u3yVlWsi1uFg5MlKiJ
	 qioxwaz8oOhf3bF+aFSk8tEsKBvEb17XrnjGoPo5Qzn7YJx59jaeyxEyEwsKmIY0/rGH0
	 B0DqMGHGuqYIiTjdmqU8bTi5kTdhqEhlFzDlv8j/7XvHFtLQwlE9uBJXNXuRxkyauJyzZ
	 5qQG5toh1dBcHCU1KikxGBACzzwF4wZUgsuRX6QDDIakr8uuPB1riIieHRA8u4UrP7P1D
	 N0j4DhxcKT7J6YR/iR+ZP6o+6Vu6EQGLeFCk8z/71kCWCJ0vY97PM/zZ4o9+Cwyp8Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8B0606A320
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 20:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8B0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPK19TR1540707
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 20:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=; b=KBq1p88qy5Ai2kfw
	2XTN6/OmwmyD+BIeC2NL8r5QvpLAlFwp1/a2GSM9HuQf68xzwYLPL+zfLah5Vd/R
	uDb2dPffGkp+M4YOpm8S4naSeSDThK1M/b0V15XpLBWejQeGix6xwnfbK+dAfaVJ
	Vn3aKcwHZjFRekNLjhOd+QYyFyT/rImUuph6MbYYwG4Z4dqjwaCvdCXT1T8VWZi5
	1FhOmQYtXTTXvb9X60fk7Z5cCjMzdgDEVgebaVcbhg6Mt2Q6ZZszAw89XWu44gY9
	H73wXa0gTblZPszaDEM+/4s++jBJdpuf8PDVA6sLCFcD7z3PT3ubJPgaLrvEY+qd
	V0FXyg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278bya8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 20:07:48 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso3414003b3a.0
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 12:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798229267; x=1798834067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=glDLZOWhTtKfbc/m0OZ0Z/+RFafDNYcHhPvCvHImGN9cfBN4lD4rsKiEINhkccMNLj
         F+nfOuz84eibsjExOunrViDCGCK6tCmU4y3Nt0z/gpYbA2KiplXoi7xApCyKfvrZ4uUt
         61ohEVuLiQzfhkGpwMkrb7CvWX/JFDVOyyoJcWpewcbVAR9kDKCn9Ew/ANsr8GnymRcg
         gLmJAYpM2lGU9g8G9989767D/pHr1L6aZauW5jRHWw8EVqlgluybcEmCe0RQyVkhyzOh
         bP3PMmUa+LqTCCNYk8795FQ4+PEZwIC1rqApRt4iBGApYiIOD613VMGRjCwJaASi/yp1
         Z9WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229267; x=1798834067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=0+5BJPH/5pt7w2mivvo4XoF+lxTMdMBpkHdohrvs2i0yaQ2v7ODdcpAxzdmGL3RBYh
         /43qnfY40hvuzMPudOjyjZxVvfa81lOtZhAAvbpgDVjzIR9LeiUiborCn9T+ZeYOhjhX
         oR0kimv1kIqH1by9n+4Wrwy4Od8qO+fpexjKrtea6XM9IG0sQijlqal9Y6V70pO+WFia
         rCufosCQS5xGChL3B/0f1mSZellzuoiYOjMoYzE3WbFKNbbn0c57FtfIVWhDC+g02FKL
         oxAzyWJfeOS45AMBT8lhH/sX0XEv2YTPqOSDJLUW+IhdBgKEAjy5+iwSIBiVv5R8fuBN
         A9Bw==
X-Forwarded-Encrypted: i=1; AL+hErFlEbjVwGOcuhqHQdQt12KxnKvzyQvh7h1cbXmEGQ9/nIXMmaGKDRz4z8ErAT+XOGc0per5NXqsbX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV85cCdLH56QjYxJqu64Q7sKbjUAu6uZAkTtZ7qHk6hwg682p4
	BX8/F0qb85/wylYH5QTfKu3KhINEnC7ppin8yD0gdcQuwgr2hkpHBpL+1TnW7GCwujb7veq3/IQ
	RoljALo5iIiDbSQ9zBLGUF6+qUfFxGTLjE1QXvNzi96SQiZl5gh3pw3N3V5qaRuM=
X-Gm-Gg: AZFdTZeN86SD5hW2BGbB8xmq9fx6JcrmQIvxRkzWBvUNZHSjm3CMIm5wP07Vij1/Nc4
	bcgSpsKOXHgTD9eUuIRHETOgyKJKkjKTqjDWyP2X1DU8RBO56uWCOW9oYYW9xaE2pgAO7kGFPI5
	INtCmeBhCbMJrLJg6J24EQ3zW/tUFccpFHXTbRPKZKcuYJPDEGNlaPnnAXuzWjeU0oFlFIl8Yos
	ObfgkcQlNVosVghOcE4kett4BS1tpabpa5HcRrJ7cQfAAXddQEnnwb2W5cneMdvGD64I2WqiCne
	2kGE12mht9b94Hu8CbyvRBGdkhdC6485JnB7otCNvzYm/vUmSn50QazKnaHqwfAR66/7TdaE4LE
	xRpQnswtKsUkgNfhZUopMT122qCGyu7PTVmq81TXhVp9I9MPLIZPGjUXLqSYYNXx9LLkAeAFtmQ
	nd1Aa8EBOABwYzT/Kmdex3cg4vxW6bLqYX+9UNDS6Lb7pImoWbcBU=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460897a91.10.1798229267143;
        Fri, 25 Dec 2026 12:07:47 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460866a91.10.1798229266549;
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Received: from ?IPV6:2401:4900:88f6:17a8:9108:4bbd:966:445a? ([2401:4900:88f6:17a8:9108:4bbd:966:445a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17206508a91.1.2026.12.25.12.07.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Message-ID: <69ada3d3-ef3d-4633-a417-30bbd7314a73@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 01:37:38 +0530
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
 <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX7kGKmGtNKoYA
 8hTxYfQsfd1jSa9szLvMOoKwXIIcM+OAH85PL5GaadHCn6KEtfJr2k2YQilR77V1D/I86oJx+aF
 6A6hOEnjRMkMdov9Xe3pHRxuB4g8t8uNYDEyuf6T6aCUcATrC00xQXaTNDHHmI/YxCiZS00HIeX
 Ty0u/9WC6hKyf+gtAuVUfRbPRVWxPbgNYez6Honk04YwJ/ZVHH6upR+RWehASJmWw2LRb3EcTCL
 E9hSyCQZaYhwlALHPHeRY+xnq1E1mzMatOMB+K01hiz+3+pP64iynz/MW5Av/mPe5PU9CDrd1Ko
 H2N1Fnx8tIV7HHd1wnUmMl3CP6HgOjr4yZE/oLsrwJB0mFYXQFk4UnMsJgwiEoqpkQbqVxJ/ftE
 /tvrN1/mYn3J2VcOn55u/Mabo5+aZ2wN22f5fAQBlI+cx1CRKQ7VJPbc5VB2LVZtWb8tx3yQ2/c
 cz4mt66juYoy+TcAxzg==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2ecd14 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=CuXeBNVtSJWaSE-dq1kA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX1g6qQ8dzmlPj
 0LWjyjoMZAzEoZx0+JlPHVYSYVrbAOsexyawLCvfYy1MXepXzSfmBlH6z+QK73kds6nIbQhSMap
 uxzyoEQtlNOaeQ0Wex7LpEtzSMydFB0=
X-Proofpoint-ORIG-GUID: ScizgUG3V756sGQr8b8GWetqczI3Nh9b
X-Proofpoint-GUID: ScizgUG3V756sGQr8b8GWetqczI3Nh9b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250080



On 12/11/2026 6:28 PM, Konrad Dybcio wrote:
> On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
>> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
>> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
>> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
>> the PWRSTS_RET_ON flag for USB GDSC's.
>>
>> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
>> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>> ---
> 
> Please fix this for all affected SoCs, perhaps at once
> 
> I believe this concerns the GDSCs that are in front of any
> autonomous-mode-capable QMP PHYs (which is not necessarily
> separate from the associated controller GDSC on all,
> particularly older platforms) - so perhaps MSM8994 and
> anything newer (or 20nm and lower), it seems
> 
> It also seems like the UFS PHY has a similar low-power mode
> ("hibernate", perhaps the same hibern8 that the UFS driver
> refers to?), although 14nm docs claim that anything that's
> not msm8996 should be able to retain state just fine as they
> hang off of MX..
> 
> I think the story rhymes for all PCIe PHYs that can do L1ss
> 
> I'm not sure about the tunneled ports and I think USB4 GDSCs
> aren't covered by this usecase


Thanks Konrad for your review.

I agree that we should cover the other affected SoCs as well. I will
evaluate the GDSCs requiring this support across other SoCs and address
them in a separate follow-up series once the current changes are merged.

Thanks,
Jagadeesh
