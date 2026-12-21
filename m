Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830138;
	b=vOSw10i+qJUCQYRB7XZqkDcyiL8pvagwHciFhzcpS6li2qi9Civg5oubntYFXjM/mO4R
	 I2z3tqSVwbMME0CQK5eRgmNJf6W6btRa7Y53T05fJWl+VtDquQJho4daZDBzIsJdpCfkA
	 ps43yG4ETmhP611N/33gwk13NqtGjL9vqeBMaT52vpYtR5m3tbsQ5aGamHSWhYXFOqOB9
	 3Kp+nDno0OntlLQP7o5ebo4Tg96fgf6ha9wPMtzRyNRSe3BG6Q6V2CIn1Lwrn8WgSxnZw
	 gr2SKcjimhAL6Ak0mHGK8lH9jUK3O1UE/RwJ5SNAVHRxwvEhXUec6FwFDNVbPoVrIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
	b=z3+WTIs3q2JOT+M63I4XjHQD8Ffq5WVikMHlpKdYkKnO74SwvR0xJ9go8xPziIc3FHlM
	 4b1Nz8ghHRMFnPkmk/Q++pVBq589nXGmqr/NFB0UHHumYjR62xbAhHv/EYXeWHMruCEOw
	 MH/vGMSV86LWbs5Ke+DSNQgo5MucwQHCSBjSk5UTZcKz39K/y7pjOqHE5aApO7C6J5jZD
	 b/58ZLn22kpB9N0izQkxt2i18vCyNXFjis4B/+LF/UK6rOWIXzUufBCI9xs66dhLQl97u
	 OGhzN0QystwA7gc3RroZLFTgElV0YGfJ73qfX8BA3ouprSHddmQN25tfhkMJ7tbLZvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56B0606A33C
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56B0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aRrl3666122
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=; b=ikUFmVXpKQND5Qq1
	N5j3E4Z8hp01PUMYvE0DsxSffF1zWBYTcUj5uKsMIDtTd2Ld9xFBE7mrkz7eIRhQ
	yHv6FtMYquVhuYN6MRiqQU+jjzG77IOGZuKWTV4gv4eapCx2xl5Cer2UvoCZwMAT
	RPxnRnwAHWuDMe3i+e2qXM1mfpBkqX9zZRnaEyyNp9ZcRcXKvDGcVBWgSB4V3uBj
	FQis4ZkTFpmj4fpe9S33RxZ80XBMFo8OpjDcXAzE7hcHmu3SILD3nUhtBm4g29Dc
	VaatOvcdZiXWLR5MkinxeaId7tY7KTpv8h7O4TgA4rPkE3PqaZcgsUlaNoGK3aaj
	BVV0Wg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw3b9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so483358a91.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 21:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797830136; x=1798434936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=iEpwDETClt9QVSssKyPLSjVkbGClIIPjBMTp4BhqTDoGbCaeHSlHyUHkzzgZel5MV1
         ek7C5YidVU3gGAWIMvB2tAf8w2BWCh2OEVMY/X/2RT3EEnaYqZZQfhIl4O8Q97DhfqTs
         rXu2+VZqWBReNmw9/odlFEpFxSudN8TC2OrfKQLHOgSDnHuNDK3XedJmzoLkN4NFm/eX
         tVDZpydm6OyGGEFZ0LS71NN6InhMtQLopNUiPNMmuRyFVCQXfIDzJJ7jvvDEGT/3Qz66
         CKQYHQHoLHENq+WH6ZBi3CYF6u1wi5X+DSFMDlSxqHPjatSyN9xisRfYNswK+AE0TWdN
         lJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830136; x=1798434936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=YDy2wAhpc3z88RclEFNumwEefU3RNVSbaZriRRegkKRJUhbcF6RNX8+2w5AyspmtsO
         VcnoFKTM07qlYfCeRke7iSnrpUX+AS1IWAWdOK5t8hv/lOorTlSvqXUXWVD096brzzfV
         Zf1Hp3hHVWb0rDYMp0GJt6nMjFko6uT/HcSwNR4SulHMArFKeJGivI1afRFoJdxWnQFX
         w0CX9rZGhAYtjXWTlmb7Y60SlwxZP71Dx+iDI+jeJK8hnxjn9ciOrXP5qoWNSHvfuaA9
         Hr8XsCMMjeM9xKkyEcTHZjrb3GNxFyrYaGGR8v1wGOZwPBKrxeqsZLXeR0ydwsB6RyM3
         bq5Q==
X-Forwarded-Encrypted: i=1; AL+hErF9GBi+dJZ/24/xwHW7e6OOpb3sc2xkoWlu/1adPlRXgGgZcCJsehOJfyZCZXrKYPTRPD5qpWFmOes=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8nVN4bF8SwsZ6snCs3cuY0hQk62urf5THpRi/BW8buKbMQDqd
	FrrHsr//TcpOWojwjxjU3H49jc+84EVvZapGS/G4MeeLhRCnlUCNvIg+Aw2LZ+rXDre2hcjhkra
	SHXvlHbJPXAQy5gpWnUy4Kg2OWRKao6x9Q2FtdlOJQa77l/cHScv4BS2BRekSwIU=
X-Gm-Gg: AZFdTZdqgRkI3P22Q12zxacjkLLXvotbhpJ1eyNbmaQ5kQAOpKO+dd6uXaPLECnVTYH
	m4O+yNa3qpenAMmrExtPZaG2b5fGN4lWddmQzAZQUu5gmqoZR5eHQObH43Vcpi14WbYsZXpdbz9
	ocaBOwDutqR5LRkgiLP5KwECN/t7LGCX/HGSfaBVCcOO42oXPLPgxpsT494dNWy1iDrovyNI0tv
	uBB2YVd755WE/UB62GphsKD2TRpHYmbd/T5WQSMvKFiySs+jtojiVLATKgCnph3H3+LUlqgcCUh
	H6Dy1aXlU7iqYbiCFXGIzeGtUzcmcgl1MbIYAg1vcJ06aTaugJRNWVAB/0nXiHs0Kc8fFTPeCsJ
	weCIYhtQBnbVnWfy9BT3KYcRMeKH95Gtv9S0o4jrymVRZfggpmUdfvT6E3/MpX1oZJCjNPWuQIm
	ThQfN5DYVY6LfU71hn9w2U7SlN4byHXtaD0HJMfUbjMcyfqY0e
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160544a91.17.1797830135321;
        Sun, 20 Dec 2026 21:15:35 -0800 (PST)
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160510a91.17.1797830134768;
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm9210294a91.1.2026.12.20.21.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Message-ID: <443adcfd-28a7-44d7-b7a3-0bc57ec7cf3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:15:28 +0800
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
 <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28b5f8 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=le7G2npM_9UIWpD_OBcA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: LTgim7WC9rMrUJ1CIGiuXSbjXHAZ3M6g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX5djAc78XmJwn
 eMbj2H6j4ePPqkIJelI1/t15dYO74cJP7lF4VlK92WCPfmZnb5qFeI3beYFg7OuW34WCBwCSHIR
 uaQIQ0Fzm7JY87RkwrGOj11QUvMAooCo1LSzqYVy/Afz8tBLEJ4k8jrfukB3Zz9fNxA9tIxHcDA
 s1IKim8je1Fsl3SHQBIBqmWEY4RvTK5wSA4ZDjqB2F8ZaIwcHMoraXk6yij+NCwC1BGIlBWH5XF
 mTi6a5trVMjJaQ/GLts1X5gm8RKp6kwwwRjo4e7OkwOOO4eNMYphFWxaSZAQLW7fvG/pZZYWtI5
 4SQGo/dg+LIgvW0XKMo2tiSWhHIVZQboB0Id1sRfAeitl+/aFgoq5xaa6DqHInI0gpYAi56O9bB
 qYG8sH+PDxjQkZXqOLmkqI67Yi27ac+Oxo1wzaKiD4J8tPON3662A42bctpclBIurPFnYRb7WCJ
 mp4ycSpoFcRSKSvys4w==
X-Proofpoint-ORIG-GUID: LTgim7WC9rMrUJ1CIGiuXSbjXHAZ3M6g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfXwt51S6EovFyR
 49xKx20+v3EMBAVgIK6cPZg+mWIRpw75aUwZg+ogj3ZCdBftaaJgz2wmYLyiQnNrtUYbOjg8S6C
 tWpc2Hjn9M4bGVUwMfhJ+FV8As4Gjuc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210014



On 12/18/2026 9:25 PM, Konrad Dybcio wrote:
> On 11/16/26 11:19 AM, Luo Jie wrote:
>> NSS clock controller provides the clocks and resets to the networking
>> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
>> the integrated EPHY.
>>
>> Note that the CMN PLL output clock names are reversed with respect to the
>> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
>> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
>> Documentation is added in the DTS file to call this out and avoid
>> confusion.
> 
> But is that a SoC-level confusion, i.e. are the internal connections
> mislabeled, or is that just a mistake in the Linux driver?
> 
> Konrad

It is at the SoC level, not a driver mistake. The CMN PLL clock IDs
(IPQ5210_NSS_CLK, IPQ5210_PPE_CLK) follow the names of the CMN PLL's
output divider registers in the hardware documentation. On IPQ5210,
the SoC integration routes these two outputs crossed: the CMN PLL "PPE"
output feeds the NSS clock input of the NSS hardware block, and the
CMN PLL "NSS" output feeds its PPE clock input.

This cross-connection only exists on IPQ5210. It is corrected on later
SoCs such as IPQ9650.
