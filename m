Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992049;
	b=H4TD7J7GEJibYISAubBMUcwwD9V914qhGuCeOPeERm03JO3Befz8T8geVw3DpzBiMZpa
	 Xo8iBiA4cTDb8XWh1CBuQGY01LcE67HP+DCxods3GvkxoqhrJLiKVjtfa/KQVSIFnHX2a
	 L3/4foSVa7f48zQbaHhFZLLNMTh6lQOWZrWsAw9SDKz+Jz0Fabg0i4sVoszluezssJtRv
	 rl4RmUW6QROK1B0sfR/dcLhVfg0bEwmSAHYiNJCOUyMJ3eTrbA1xbi+0ypaB8mXJcvUg0
	 OUn83GxmK7Qjtnw9cxjdHcKmxSbXMkqc2VOs+ATTEFUbD/IaWLjLPpRY0hRpI1T2zEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
	b=v6kcbSBYRpR47QkHqV7+6DGpukf8RZXl0TKEZKDZj0kP7i/Ga3w4zfDlk9m58z95IzB2
	 OBS21AzMubDrbCghkCp1EquN2Mr8R66sMVV6IUV3b796jDUGO/iIYbSIAkADNwhTeYAs3
	 DMKCCTHRKk/n77GGbAILgGhIgknQW5j8jrwpUcNvY8xu49tjjvbULyAOKxbIgQ756Nl8m
	 Z4IMMdLPjWNvU2eO4Gkjqler67W1vdzsXVH9nbUKgDK+EYPWbb0moCGmLl0bbNSs2d3Eo
	 0BPFjveo02Q9QH1wFKvWQfZgxf7G5qThNLAtLEklfJEggZhyOxc/lPuknrxIhnNxLWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BC9606A338
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BC9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqLf904772
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:27:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=; b=WyX9BYSiTM6WycuR
	tuM7BiaG6FTLmqwCB9Ki/3CJAGO9PccPhl8MgU4AmHZ3nn+qpA3wOXaHS8sa+V6K
	d7CZzIcvoZlsqSbQ/PCDTWNCBVVuU0yvks6MU3RmjC5zE8u3y3GnftuZVaA5TgiZ
	gvzg3y36SiM7nwmtEBxCqwURQHvfUIm647+gzhhK2FpmuOUV5YTylcpLLU4/xeti
	d/87cw8pBgfwCzK/iMGK6zSKpyFl/nxzTsnbP9nDSfs44D+8n62TlXM5InAktGl8
	XZUvesbnGuBoB6EWvrKq4vmLxXKSiom207l17RGnWWg/zeDZy1zzc+7zP3w5fu2G
	8A7s6w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpace4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:27:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so3268611cf.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 04:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992047; x=1797596847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=ATqN7rIlBVYhMsVGwzMj24s4+Ws9g8d90XgrsqxDll0etFEI/DvIrohrDQsTUrcM4N
         LIBmW63EL3f7+KPklbBvNM9JnU/iNxtebXrhvejIMc3J2zBuleonkX0yVNlP+6Vfj99/
         zxrn2nBReSTL/iCmXrk+xWN/dNNh6jCe3+pJNRSk3pUZCKhC4sw+BeI6RniaB1BXpZC3
         h7IVNpxGfOPj4qEEQsV1V5wCfn0FRta1QzCPxAz+B3DtqTOr502vhRaVbsLvd7MFAlKh
         6zcOOtLD+CErjRedtDD/9614Bm3kE/C4qRtof5FoP5+lKnCNyB74exlxbzhCtcKKjMfm
         IJcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992047; x=1797596847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=z5PRL+mNc0YJpUJkQhBCKDshfuoeB/B+iTQ54PDE9PkiPs+xySbsQ+RXmN96SFYvzp
         XuIJMFmtJSbLci5pnuq0uKuyk8NRveZDKHRijJU/qQMkuhculyVUDdBb6kI4+vGtT+gf
         0B8NboCgdpRycryT7vf7RPAMoxOv4/RmewKUqKp2szH8Gwxu5sSO+mHBMCrITSN44jAk
         K2K3ZvC6SEHKbAWOf0Q2zhNNVgZKYfcTz+03UM0oJMsGAZCueqrt3o4NIf0Yn3bKp/qF
         5NlCnoB4xPhhlJSatiejnA6JXcgv9B3z+M4zNDmoTb1X+6qTSF6S5OEONy4E0AKlPj3X
         FkDQ==
X-Forwarded-Encrypted: i=1; AL+hErGmwwekGC0216ggdx1MXSYpcfVPlUunACsvTeOxPjuxpLeGG39SYedqnLxk79scr/E3M/Kl+FfA/q4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q8PZbJZ8E6wLqlMlWs2WTdlWNySJ52rg7DM2R2CUhKBsA1YIM
	GrDk/QmJlHhEtwxb5NgCe7on+9mbsntdNboDSgb0wAg5S6ERZ/z2xIxAiHdpSfLiAJsuEWHcZx9
	MtE3k/U99Xk4WcCf7LNghgj06nn4OYPtz91dmSy3QoFNkGvzACpki6W4JxCuIr4s=
X-Gm-Gg: AZFdTZcRUdObTBJ2wfPRSUqbVnbTRTdfvxVS5peiMQNpMoOn/W4wFryChPIL9DvzDQK
	pfyL9l2kzn7utzPSvQ+ib3uijfiyT2aZkcDtu7IA6rrQGx95k6P1G7MQ78jQgcJvkMFBZOimumJ
	OqZjwHJf/+8+eFHxX/lqQO4YRr9lmmtIQCM23K8YMkqkd999R++vdYdpqb/kfAElQSYKjDAyoeC
	y10rHvJ71emBMd51iRCf87U4Z4xvVBOG3Zl+ksud5FtNOuVrPtIHqLJ21HQImPNy1l88qWTOoxm
	SepDkaVm1Ki9HdO8470DgBFX0LhtnfEfwVfHtkgqvFxUORGK7D9kLVNHpKsOcJRyNvusSTDnH9U
	rCVXokBap045wpG1oq/2H7b0vcOuzh6LfnohE6TrnAqgglm+qmbmE3rAC1iF5wLMT/YSLxdA=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384851cf.1.1796992046815;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384331cf.1.1796992046385;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm655832a12.24.2026.12.11.04.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:27:24 -0800 (PST)
Message-ID: <50e5404a-38db-46bb-9ccb-314abe15d3a8@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:27:20 +0100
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
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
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
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX64ue7T4M5MHz
 BfqAKURyPSaPhnftIgl36IXS8t97DNgjxHO3SqUgetjskU602/i8y+WesS5gnBvJBl79jWwOjzd
 rL/X2rhWegK4L7S17Clo8Ol5v63szW4=
X-Proofpoint-GUID: PCo39ufBnnl4CnoE681gHgFibMNp-fXS
X-Proofpoint-ORIG-GUID: PCo39ufBnnl4CnoE681gHgFibMNp-fXS
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bec2f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfXxS7XqyNb8JSc
 etZcaBEoA3rn/YgVCkuz7c61Cz4z0psLZqh9ekzYdGvEbSuQchqUR4aWc+Lcs0AjTcnaDdxV8Jk
 MnoRbNOior2Pd6+/+18WNwvzBiSQz0kqVoTsl9/ahCX+LPdgwMtaPE8Wx+5xj6xvhajRP0Cqt89
 p10S4trIXxmUd6ag4ha4kbwjrXS+Ox6vZuaMbihZX/R0vnVyOqPPzq1wH//kDOJH1xLDahCVnFQ
 m9qrPidqE84XfBDNxtCD7fRpXauJaD8gbdM1Br5KuEjOwDAbmnflrh5kJou/eHSjRvruK4mPiCK
 Ua4n0PC3jpXxHnGdHTpo3asPVxIKgioD4pQ0OSGhhk9r1dWS2bi+QpS/ni40MU2iKt/cCN4wSUv
 E4MZhs9pd39mCzHaIuBRsONxiZGccojbQIygxo990YEBG6ODSoYQWu/LyViWWQeCE59ctuA5PWr
 qD5OKlNFTdykYZ8BjrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110049

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
