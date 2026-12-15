Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348370;
	b=ozsnnIQpI0rKoNXZVX2yupZrj0C/3ukIrdLDBgqA3eBJukVfCzpYdV9GyTDMAs3eNrUk
	 FJDdIEvszzgL5+aBRU8oyADQC/vS9I8WX478Z+vizXouk+6LV9B9WAw5s3I7gVfwseGz2
	 pNc4buitAPDkREGuGxq1c7KxIjbiDopOirPNGYHS8Vvs2aXv3mjhLiF5PbLHxqKdkUUFv
	 LXkYcRy08uL116dfit/hLfIFRl2nq9TsHcg8E+i8AxxThsI/GzVfJWVGcFD146UXopvLT
	 QVkl47PJOmWjXFQzgh+c80JEg/xVRoWea369aMlEX6WYsa5m6vxzNuZlZuDxGNPNzCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=5pZw/jXiQXgujv8IUErs2qrzqB34vj5icPfPsseUPGj8Q+bTA1LJxsoGYnJXLQGljSLN
	 gKPy1XIWpaNxhw3Wt6f4ibulF0+XagVErU3Nsvc5LEWwchkGMCu8RKeDpvNCfBY+/b8LU
	 w2z7g21lxj5dOoPAAoeFm2LYKe3qvrgjaq+eKJXQUUpXYBl1zlQi26R26H3yZuLxsEjlM
	 U6r6Y78ABUqHs9NwNO+FuWac6Yu/Y9UjpoCLnFiob96csx0L9qliJ6sS/jIPR+XzjKq6d
	 lTimFFLrBTd0h6euKcUz8k74YwXVFFaJv0RbpO3KTkboOfKB14ZyXDYF92Gvwcuflyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AF9606A31F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1sUA3493777
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=lYuZIYXm9bGTCUL2
	lCTMbMFgPFDfv+rBxtvp5lOsSC8arSgFru2iqa98ZO275Nd+zy093A1aXttenzm0
	EuzhTSBOIMZh0hqrBJIU5ALAirHC2JSXqsQOOWyLCHKStZT6sgHcrZd+962+lgPE
	rgCQVOCpgxgU4zoScQqTh/T2rUnaYrO6ktgL5+3is009Ws1itQUkQZtpEoQCOgrs
	kbj1kFqYr2ZPesVi9Ml3MK8Wq/QHIWZ/vAXK/w8A9uvp094PUW141MG2363u7jcw
	nVI0kJETjDJ2FgPvWWH31yhUIk5yTGrbMaGyn/dwY3wXMcbGBO298A/cL6Vzla2/
	v1KOLQ==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab50u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643fa203e8so36047a34.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348368; x=1797953168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=IT2wqEZFTHGmYmvu/G1GpGlIxlQ6K8xCRuoQdhgO5pQQwFu3kKL7BkOssG5+yt1rZE
         4iTm+TpeIE491Z3MYY6Br3FDFla7WHLYWmsP9cPxUdduLTXahq95NZDwNUlW8OVagC7p
         sNN60fGHc/gmihPf3MmpVlRALbfmvqb8GOQq1HWEWduYM91odpmO36Y3FhOjtQRFef3+
         94pOxOvofaycY0EUCmSx8cvvtlPHPj03R0miaI9mCCKi5+pxVTmeg9uRaUM0ry61MtXK
         rSgUxpqHqqhHthE8UXfBHl8Qs1SsSEwN8JeI3ZpN96BVLnMyomHpiZqgpFmWUmSuNsd2
         eKRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348368; x=1797953168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=O2ZmUBKsvTUtz4JU+Eg4S+mYayDYnWbAht4IQ4pJPURaDSRzXOR9JheDiOJzx1aORv
         6Uv/dzq3RdruAHzOGz8m9YVEW1ZihVoeLtlw3bXkH4pLAwtJWuV+4AhC7hkG49qzWz+c
         87T2k5ZQ0Qa6tAoI0AxmGF0K9F7R3XOA6VgnvOiLJLFjgNgzewWdzfiP82SnvM868SOz
         tBsgBaZ4ka0qidYUEfppPbI0MSR+n5Y4ftcagl7avPsK/lcBogyeEAp+Hma2ma0aTv/Z
         weA3hM246jOR6o1mpYjRiGwsY+HfExdfqOo4P5V/tZGpW+nqoFLVXEcm9KfIF/CWf3BX
         Zd4g==
X-Forwarded-Encrypted: i=1; AL+hErFWMFd4FvkZ7TkM+hvIb3DnHzTjcnR+M/2DKo/6qZocNHzO4YuFwtfnLCX4+tCBPhclrSuznL3MEG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeJnmgUYLHdWgtw9drqUc538BfpHhEMm6OJt9oYQxfZ/jlcYlY
	0MCMuZfgMA49Igg3Gbq9rf75Wo1VqM32/vKV2kNhZvA2ICmiFDYINOV7cpPUvxICIv1XznzRwvq
	kz+JoIuJzxJ4cjVkHiRZHtS8ECHNZYsz6UEfAjQzX0lymExCKo2Ak0Mw71P5cJyo=
X-Gm-Gg: AZFdTZc2r0+oudkLcK91ompFgc1ojHnwZPGcSthuEfFhMlba35CsO2Bo0Tsy5srU4qM
	GjQpTGx3aKDDjOCmqcM0pkL9ohP3cwzC2yWZ0xSnLJtBPhWBKlBJMVi6M4Z0tNou74nsza7qpE+
	jkjMBUK9D1Ifw17b3BzWIcK+uSG2WHbXPvOr+Nx2H3hi8GS3/1TDy0dVkBMtnQxILyfHSGgMfgo
	38blTOTCwC4psFcGCp6NUfozXWXyJWNs6XSud5W6s6mrJKehR8ZQyc7q2m3nYcLQIA003wTazg+
	3X8b9M9nCSyN8kdqj9NoE3yDtKGl9Z7HtyWhXP8Pr3Ot6jHkjktQqnMQiHnoBngG5UF3fNV/4DT
	SrfIZTYY+LS8RJmruNUIkRq4wTuDPz3BDW1D83AjlYQG7jpUvK7HIqYtkscfS1u2AzCJZtwI=
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681140a34.2.1797348368051;
        Tue, 15 Dec 2026 07:26:08 -0800 (PST)
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681086a34.2.1797348367550;
        Tue, 15 Dec 2026 07:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d477fsm72529466b.72.2026.12.15.07.26.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:26:06 -0800 (PST)
Message-ID: <6a648dee-560b-4a37-b45b-8fdb6351f562@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:26:02 +0100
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
Subject: Re: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX4KI1EOp3NpjT
 sITaK27GKm0AgyskjHwpcirwTiHEtcOiqLnbjbbzTaWGjczMgCV5l7t4Ks5Am0ceQzPEY2a3g/l
 2axOLYaUTkm5zUwqQIdfU9gFHsn0l/s=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215c11 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-ORIG-GUID: PNTR0YRwqEJMhsJxgdYI9Axt-C0KqfMR
X-Proofpoint-GUID: PNTR0YRwqEJMhsJxgdYI9Axt-C0KqfMR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX9RL9ZLFMsYyb
 uEnSOcU4NlqtzeIIPaQTalXezdqjKpg2euP9GxyKM7QsDw7/8fusyaK4vAEG1bhwJPt7li8cXbO
 gwGTNFAsAioZAvZWbunnt1OdXiWwSEMpIWNAm1qMGRJQiyCej9JJSpq5NJ79xDwxftkGO9bvsWF
 ren+3iqKdOtbhkQa7+IyME7TLImWdhN2/FgSpYwg1sJ+mphvVIifR3x/u3pBxINdeBAyQ945X+w
 DQjwVUMxL5X7othwK5Vmc7vmEDzphOKdvvZnNPazqkGJoDatt+AvQK7LsVG57Oj/15iCc1B23aY
 fTE3LLv6ELL78FxYWefDccBRlOMspQUMPVf1+N2zHUBfYFoSD7Cuk86ElGrgg54CP5ROLAj6jjT
 tSMfrBG+OV5xKZUapE2xGhQM6hb8OU4/9kNGc3fSn/0QK9UUZKCQv4EyGYie0wLyubikwDzXriG
 QrWZvp9+sF6NrjzodEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
