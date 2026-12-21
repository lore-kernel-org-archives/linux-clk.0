Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848777;
	b=NCMzmLvI2KAToQXfz/DCoI95MC+plUCBJXKdSTooU71YsKITt7iaCIbJ9E9AnhialGpF
	 rv52SqNFlrVASZldr0lPPiPskybUCeRU9XPfNY8bH6uJrYc1eUIojl1tpyS/kfGAve9SP
	 CqqXjjZqeInktU0kcrWgleEQ2KAKuG8xIDBeZOwTven0C81lHiPrq/b/yT9gNGCD99vot
	 ajnSrirDa1A1LHSwMNYK7OrMVM370Ha7nQdJ925Raf+4zv/KiEUL2Q60fO8bHKBSjK73o
	 kQvmZGlTvHDnkHfYfsafr+ZV6qAI9zNIcsruQaHgJ1BCTdR2x7BNvyyNozK2I5IEoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
	b=Wv6lLVU5dc0+xudPdHj9sf9bdfhGgb1pQ3WLm1IVmyS4jeHvRZbxtVbb3y7U8MREThx7
	 6x4PH6SoLufkSNj/MLMLguIAdpQZozsSjOkQwH2C0jKzRfRJqaI2RfeD/RNY2A20/D9ig
	 44vFsTIJz6kQ7X1vyh1I1Dd3W1EMc7eW+2JLJikdjAiHH1dJv++L7hPSAS/mWC0FV2j0H
	 L2voOEcf6X7cApHFW8wFW3pWI+yn7nuVyAjm/5jE7hQuxQsya/4NMV/UahsfDqT1ONmyd
	 KxrzlGXZNyDjBbxPauk/Jqdm+JKe9BD87HWCwf30psCltcH/R1N+pOTyYsE3UbIlV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VsIWX7MF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cfo0EFxD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F01606A335
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F01606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VsIWX7MF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cfo0EFxD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nw4o3837515
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=; b=VsIWX7MFlmFKJEbw
	lXuQ1hCs9fbWZUjOrcpLaZYI7tkD5RkORsFuaoRTeOsD3brdoHQVkrlHWzQKteyN
	ZConK56n+O4qpon0/Pi40Z7hZ72LRCYaFwtDKjbbQlpaH6MRlnSfRCHXziugggke
	L58WvvG+ersIabJItLjPPgkq7CFQDsNz0yhrvGIR/hgDZwsWMGWHw8YnNMOPDdP6
	BBIT+AYWUqO+Yes7sVBGe3f3uq78aHMzDgnlAV0t7Mo6hPqu/8KPaMGr6i9FFVXV
	JDrpO801NjSSNdPN6nqhtxDiqtcYvr895Ju2J8zCId2WptIeaEkmVJ022EsIc1Yq
	DTL0jw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rwts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524f783ab3so55544085a.2
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 02:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848775; x=1798453575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
        b=Cfo0EFxDbSK22OMCr1iTV+7LgEA4exRbMHWCfdEWJC6B0sCjPJMp1Dpa3VapiR+ko4
         AfAJOrZ+Belao3CgJBSePnFtJ+Nycdl1TnhQeVAkVu3+nXy61I5egH/QUaP1pDe/AJ2M
         zji2BEhIniAROeAOQGJVbyvIV72XpBKz8CcIrg7cA92IJDWPHiA2RVNLJMq+bpqvzBUI
         GG3e2f9I4L24eUvTakRF9ogLRD6nRkIzQEzEWhVQv4hgBxi5gumzbcgubW6ghCkDNbAM
         zoqNg79AUF6fM+u5lR+M9WqXHc7+qNK88YcXlndFrkb0+lbqreL2dnlmsctflSYSIB8w
         t90Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848775; x=1798453575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
        b=vY14nBr1t9RwZPi/cF+O6NnYNCGozCidqpTPfIXRGEVMKAsOw9RbjAIPvNNzMISNdq
         7NlPJ8HCykbk5UnxElkI1KKD/NOoKqNLnpLOp+f60geW5yRsToUNG1MHccOYI9fMq8oM
         mI8f4Gjh24vV45DACCKXbiV1Lo72gulnBO8NgOg5fKDJ5gbcqgeTv4fC9ktNgV/9SzK9
         Yubncw8XJAZu4PgQSP4VAMIkTU/VM7SkJV3Rh1hR3MZe7hCxvsQgpMNq6zrlyrRgnXm8
         20pMIhsyX2XB8CLs0IywmCZn1fZxi8ZpUQ4G62nFTfSqfG+sZNyfAowEjZxu9r5g7STc
         /hEw==
X-Forwarded-Encrypted: i=1; AL+hErEOTyouAyLrpOUyWugim9VJIrcFcbXjBZ5fOPZtY2LqcmWUxHSti+kYrEvJ5bBD8RjhpPE9cUCRXC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4uutkjiWuXa4wb+T4zBaH0mJR3Ny7t+2cvLBAict2HKnhv2q2
	QiLD1pubb4obNcMUFfXHJrdnJemsVa08oaFxd6PD5sUZQxS6W53pwaDgPA6NntyCmV4UxV2sak3
	eCkhaH510HUtwpnO6QoQj3YBSIEtm0y5678OKWuwQ9edMQVlxcvE28n0SiVpJ32g=
X-Gm-Gg: AZFdTZenwVcha+/F35hUzzd37DHDAcGx12Q9m70jVsAI4NZI26SBov2vPLxhBL9sXRO
	RHNgpQ6OlVZFQNBKf7YZHUaPrX1lV/ji0GZ6o5NbWNr8wSALku5PgwwrKAhOCKnABwhr4RrTPNP
	JdeAqWF4MgxDaDyiUmx11WEGzin0CrzcGlXYx2xQDaA/nBkdjQ+0xMwlRGi0F16FUtFhjsHkkGG
	qSIOZqo1or3zI5aYu3ZMjoIkm1fjooc4UlhIpvOfReMl4m3oQuXbAqCPHqjncoePLzg/T7nOZcb
	wg44bhKcAiqsbHrFSZftLPFHJnPjLICtmsP+tOlsyWDfWg3V1B7JRKLCuuKpD4zVTqr015nmthj
	LPoxxb2Tk0FumKU3qAi9P7pYRVknkFQLpU0LxoSj5IkVADOIe1RzyVXosUi+FTaCvEDt+JE4SDP
	C0TsyIgg==
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr109625521cf.3.1797848774776;
        Mon, 21 Dec 2026 02:26:14 -0800 (PST)
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr109625371cf.3.1797848774350;
        Mon, 21 Dec 2026 02:26:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm162770066b.25.2026.12.21.02.26.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:13 -0800 (PST)
Message-ID: <0077a5a2-c539-4468-b834-f646b7fb6d4b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:10 +0100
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
Subject: Re: [PATCH v2 6/9] clk: qcom: mmcc-msm8996: configure the PLLs at
 probe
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
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX8u8gOPhCNTFE
 a0LiL2tBvDvK1wQExcRTlGgr/wQgVgZLhHupmH7Z4L79z1RvcagnGKQlQxIdaXeZj0W5lKMBin2
 vzMjhUx3MFb2epkTkNSd7JZBescGmM4=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28fec7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=fzPj0LnuiPSSRbFblxYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: OW_gEpAJNEaWlMgVns5_p-nhrRpGJ4Hy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX3xhsjD8udTSf
 yoLiVlZx9JVSWzEIvWv7568V8CyU7v/wYTNh7K7k6apYjA290UlP7FqYe5hjeaHkX6E7VIVaJbh
 wwdmyGWYffE4IkZS07osmlAq1HAeruG7RudG9ggVyhWy7IOQb6+sZS2L6LBW3w5yPksj5ghAlsE
 GZj0zDpA2/iQjDByuDMOWhKCYHk6V3D7AomIbywJag3gdos1tZo/pGDaRGnD125Ak1zwk/s3mH+
 uTbzsYkeRUGX2qhzpto/B0eiEiX05aaWmM8Jb/FEEJxPLdUHpuQucVXAZj36ZFxImDAPoxSKqwP
 o4o27wjHCYy1B9hjTScGZOl3wqCQHLJ7svt5P60kR1Pt93qv2HOIzhbiU+GNDHzPubwB00ReCIL
 NxhmFhDjcTupcW5Ax0Y/cPMDaUXxdPh8cqSPZTcs82ALBUi/1NtkPUKShVix90X5uVVkfTO4K0i
 Yl9pu5FBDe+la86VwfQ==
X-Proofpoint-GUID: OW_gEpAJNEaWlMgVns5_p-nhrRpGJ4Hy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The driver never programs its PLLs. Their rates come from the
> assigned-clock-rates of the mmcc node and their remaining settings from
> whatever the bootloader leaves behind. On the DB820c the bootloader
> configures only MMPLL0 and MMPLL1; every other PLL is left at its reset
> state with a zero L value. Without the assigned rates the first clock
> switched to such a PLL kills the board: when the display driver moves
> the MDP clock to MMPLL5 the kernel reports "mmpll5_early failed to
> enable!" and the SoC resets.
> 
> Program the PLLs at probe with the configuration used by the vendor
> driver, which also sets MMPLL3 to the 1040 MHz that the video clock
> frequency table expects on v3 and MSM8996 Pro silicon. MMPLL9 is
> programmed to the 624 MHz the device tree assigns to it today. MMPLL0
> and MMPLL1 are left alone: they are voted PLLs that the bootloader sets
> up and may keep running, as on SDM660. A PLL that is already locked at
> probe is not reprogrammed either, so that a bootloader display using it
> is not disturbed. Device trees that assign PLL rates still override
> these after probe.
> 
> Fixes: c252659770db ("clk: qcom: Add MSM8996 Multimedia Clock Controller (MMCC) driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
