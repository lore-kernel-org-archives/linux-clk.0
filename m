Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994183;
	b=iKk7VIZJ7aYxTaDWhT0WBHyLhqNKOb34fgT3HbURg+DsEDqPD+N/WG6utFvFLZhyNaJJ
	 4a+30apGU0YFxvqyW4o04pK2T3Jxcvj8evazxTy8eBvQxWNgkCWBZFPyH8mCbW1cVlpSG
	 GtuYTD03F9Q7m+ZPih1xaf05vo1mmjgBj5YgN3aoSOcLqUmZXJAvYckt5ixrjqC2HrWUZ
	 FGfzOOB4ibup415F+UNv/v3kPfBCrlv3jJhqe39CM8op0xjz/19taZtlXr9/ddJalZYof
	 FayGkXomNlvQXOKRghZDhOGMND+7jOFKy/z8Wwxaqnl39E4VdlSAEceVXiyE2G5U4+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
	b=wDWw8w/AoCMVm9sInzg5cIU01VwzfcoycLu+SLmXAJ5qe5XSTYHL2oweWDnFLbd9DD9Z
	 ZkaEB9qGfMwzmBjmf5UVibmnfuRIQ9cExkKknLnkHV9uKzSAQveY1uUiaao/nSXVw19WV
	 XB5iauq5FYL7qUdi9KPlq37l4sP04pJy1M0F5jppfmrZ2EtT89nHdsjYX8tlLsW9VywLE
	 BLNbToCxmiTvFfpjBWNN3Tu4ecX28kUJoayLGHHqDwQwVo1ZBrUWPGZEbPtuTFcgNtK6X
	 PY8ag/gf9Z1EuhZLjlF3AGJ9yYlkvAqVAClEdmo9cBNvr8WSIePeJg1XrG9cST40Ldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmVhY2nI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFY8ES8i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B54606A334
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B54606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmVhY2nI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFY8ES8i
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qC5W3115225
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=; b=SmVhY2nIvnwcyhCj
	V694WoqkC7wXKW9hqJuIItZYtGl2Kx9GovYiixibrOP8Mb3P6w7jFKAwVdgIBisO
	DCzvnLA/iuCK4MB1V0+Zbf9I81D/s4XuLPOIMEVo7bUrP2jPuCOz2Qt41IevChur
	YeOQPF5lBX3FlE4DsSin7YZdYeC9ALSRuzSfHmiixp3VHuiFFoKvFb7VN8jC1MWQ
	HmNCny4htLSTO/wcnhXYVX+3LdRyus1lWfqdxVu4S7mi2L4a3mivLHYtkOyIgEQ1
	U3Yti2+7YMQk3dAPROGGWEqIiaMDM/6ieEDs5UDGACb78O4feBlSbMoA3BYWxQVu
	AKo6ag==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk2nf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:03:01 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a12aa8ec06so11795241.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994181; x=1797598981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=CFY8ES8imQhgcMa88uWHOG6TcQyzZxVasl6sbz5mCZu0d2RL/CN948Ro+iXG+MQhAA
         F9q3aOS4R9JRI5Q15RwmrS7sFmHQ4LYqLZPBiw+C60FOmuT8Z5fMdRJIlNNZu4bPzlcV
         lew0izqx3q9Kcn7I7RHhP9kOjCKueA50L0oKP8MvfKADjwcAAuflHqGj2rOfAka9bKDw
         JxTFSaa7FIjDEnY1I7Jfr+lD2TIB63H96f1zZqzHPhxF4jv7/9nDOsBJqZAcOD2/mSee
         LC9gdjxgfggb+98OYKkJlE6DZuDsOKRsA4gsEWWZGJ0JZqJMi27yTJIoiiyMIycOuyha
         AbGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994181; x=1797598981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=gPLD56Ddxb9t+L6T1vMTJNv1LzGMcAY4Pon+4k9j4xsVEHv2fWArS7yl9FdVvNtR00
         zLa5xfYgkNi59g/QSyGKEvLMJ9EJ2ejRXThMa+Ob1vdMv/3LXpJ9SbWsRTF7y8Rfb6dW
         JwbC5sflUD/n7TxMLZrFWsK8sOh2yL+/ZAiR3pypIl8vEY+jRsQ5u5VBmtKCQWJnso7d
         t2YZRdnRx0TLCOnph6rV550vU0OCxLzrDfyZmLbsb1m6oX3lLdogByF0jwl57LOTiyky
         mVTAv/nBb3x6WPxR5MPLIM1IynNtKSghCyVjwpB0mh7OxONAl0AIvBKmMgvK06k0EtN2
         A2cQ==
X-Forwarded-Encrypted: i=1; AL+hErGz5FKqLNNRLifmEBcVbRCZd/7pNaj0wpWBC8yRrDNY5CHhfTb13vPqwoowcclT3m+mCjy0cj2AFPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvy3yHhqHNscBj7fZte32CFNasM8mIE5Y5/TiPSust5KQYovMd
	4wV9qFSLMH8CuKmdDhVWCUREFSGBjEhkYmo8CWJ2tfxhO0Z8aDiNBxwDVEro7bx+trBWhlxvHeA
	uwuEQ94UlwH+zLh2df30KSqGAxhnB2rNlss5WrM1N/isYj5Ml71g3/pdCwzuydoMIoJGhazI=
X-Gm-Gg: AZFdTZeslwayveO8DoVuW2P6qkKg8PJZGAnx6MvMFgITcrhwp2PxHvdrRMk90TCTwkq
	4p5OoBM0D8GavJ/NuZ9cqenW2GJlwM/4aAib+lLsgiVqTteXlVYO5LJOXoX2WUgJ5jNDo2FK2EL
	G3h/XLGktZNl/cNv/wo326rqwQxbvpBNFHFv/32CsSyNSLj703OscBInvWxNfn0Kho7SkHPdb93
	SA7e6s22m/NN4EWcqYhI/z2bvUT0FfdgmC675t8M42X31Uxyl/bsbaXjpqYmtTu9YgIVN+A7UgQ
	BMA5gEcL2jRKxDqo+YxfE7yMTMy3ztpgxMFwQczU8Nm2MOKAC62/1DNkOrDwEiriB8sjn+HhmXR
	s1PvTFq+RPveeasAfxP4oM5ylqd52XUMtMw+cMHxOCRut7MbDR3r5nGXvk+UcnmQ+95cKLTo=
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1760080e0c.4.1796994180540;
        Fri, 11 Dec 2026 05:03:00 -0800 (PST)
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1759976e0c.4.1796994179903;
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm78063666b.44.2026.12.11.05.02.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Message-ID: <c595f067-b3e1-4924-8661-6ce654019df0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:02:54 +0100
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
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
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
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXy900VnHWG+to
 /2LxR2XvrT9jyaoAXE2OVFcBPUmghE9+D1oIUvCqVQFcr/n7nRS6MI6Bm4Pg/8F2veUhrmqb0Yh
 2AhXE9wFSHfIQqZQ7K6+Ys/ti4t61AbhI2owt3bVXu501C26wtLxe9UtSgOt8XlYPe1kC2yghHC
 PKYvVBu7bk27Ult33jJmlM145CR/citgpx0lMDWbGykpqgFasmEHoO8uzOIoKRw8iDGhYvNxygO
 e1vX5v8qmvFp7BwQpPul5op3WqQsNWB7LjdF+3smqaIMnnqAbKDynIkHmnZz8aQM5BWcv2JAaMw
 ANKGHkSG70sbIlJFG6XtzpB4A2by+67nSY6hyUeQsNDEC8DxZp8ETsLHCLKacAtw6cWUtdEGlZU
 OlRbxXFWO48x+0RexzsPizKUbauTDs1zuS4/auJL3WpwP30QH7wEnudhlGfBGkNCIuJazgmg+vk
 YD5EM7R/hD7Qjip+9fQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX+4f8DWDD3DOG
 EpSIXGFT3DvxEqFqwHoxBw4mMzSiFpu9en4N6iIjI12u0ioCqcpHdUXg/b+LcfkDIg91RbcIvG6
 2zucfu9zoytzHG0mgUVM03rfHZ6pb2g=
X-Proofpoint-ORIG-GUID: kcbI-StXxCROE4ctyG8iDgdjKlFnTiUG
X-Proofpoint-GUID: kcbI-StXxCROE4ctyG8iDgdjKlFnTiUG
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf485 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=j4lAi5ANk8ZcDuiCTJUA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,

This goes in the right direction, but we're missing the 'smoking gun'
as Claude would put it.. i.e. what is the difference in the wakeup
case vs the !wakeup case that makes this a problem

Konrad

> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
> 
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -13,6 +13,7 @@
>  #include <linux/kernel.h>
>  #include <linux/interconnect.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/phy/phy.h>
>  #include <linux/usb/of.h>
>  #include <linux/reset.h>
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
>  		for (i = 0; i < qcom->num_ports; i++)
>  			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
>  		dwc3_qcom_enable_interrupts(qcom);
> +		dev_pm_genpd_set_hwmode(qcom->dev, true);
>  	}
>  
>  	qcom->is_suspended = true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>  	if (!qcom->is_suspended)
>  		return 0;
>  
> +	dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>  	if (dwc3_qcom_is_host(qcom) && wakeup)
>  		dwc3_qcom_disable_interrupts(qcom);
>  
> 
