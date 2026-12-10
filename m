Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908647;
	b=IoOF1oaPSXnmQMjG2vg46V/mEbo5NH2rcGEDZ6f1O0bnMw0S6JyJCv/GQwBPyXqkx+dB
	 Stg0ZN13Ok3aK00EMK+gHf0SK7BMuALUWqhRSdiGylW7hkP8VRAPkaLJ006jLGRIeXyDW
	 qWIam1ImO9HUwO1Itph3C7n5PnRTGBTq/BfFyvwpaNTMWsmYrhu4e2LkfIkFkWQIvF15b
	 ZDqlqSi+o1UuYILoW8RuuQrZjZkOuCqEnO6UomFF2/l439ohSiZdPbOvyrDtu+gWHchN1
	 RHVWDLXfRQ4ZYoaWAuRxPEg0gGJqvzf4CPx5cI8G25M0Gvq7L6ybjT9TDobYI3aGoWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=;
	b=ArrHa9CbrR5ZdCbrHBXPesZNQZquVIoL+naMIVkTTcts92WQSqZxsZcoL4+FI7TLjX36
	 RbRKDlhJzYBmTvEOh51hVnEe7rNBULcKiXcTShBlVDKYQMFgNa+iJWgOyJTEs569XnLdW
	 ypVlbn8Zas4SGTIAs9yTD3dBbRdq/OXGEEHZ0GQDvSA72ZdPyj4YHZBD9C8KqRtpq6sjO
	 BVc+RHFUqXi6S5SKL4cMN8epEettSDoKPK1OOR8TbgMcS0lnzl1AJ3KkcHyhk2j514A0J
	 n5iZuL16RUrjkETJb4/fqZhE51EGhRwgKd0Mm/nBkNgc6ur9j4sv8ValMoUdrPZIyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G+lfJwvy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0MUGYBa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ECE606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17ECE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G+lfJwvy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0MUGYBa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABsQrv4012871
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=; b=G+lfJwvyTY1SG7Gy
	FXMs7TIU4jR+k3DppHCB/BH/W0S+qb4AOSB1O9MHeqzewBxtDEuC/dbotWut+xKl
	+1C8fzhq7A22SH3SH/1xu1d/twiKw43tTrfdocctl/f1ITwKq3JNJJB0LQeQWTJ+
	/P3CZvTAlG8zwsTZMrcg9vtPkz8VJRhY2YAr4klFxgxUABbciuSMH8WSiG2q+SnI
	5eaOXGbIR7oyavhKKlOnhmjRhlFbxQCYUN8vAZKXzenpb8MxF5cpoRLEaF9dPB5a
	tTnFV+kMgjzVi/QZTNCfGHWnMs8QqGUoKObuyciiAXN8ImCY3db7lFaBZF0B1E85
	KuyogA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9j4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:17:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f15942731so27340241.2
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 05:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908645; x=1797513445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=;
        b=h0MUGYBahloGpvOBtzVArF4K8rNhovJUZkDvqEH68Snw9pix3sfo505jbbc8zESJVP
         mGPmFlByHqRmK9jARfhlaExT+JVqOz1MaTZvXyuIN+cHd8n6cTCEyl/AaNAeg15HoDWx
         s8RuFFWRbf9AGSygIBSXkoLqaVkErVmpQApYQ2r92MPFrqXzb5BtJy+1dsJlaCv9TqCP
         nPrtwREuJtPePpB1lUGjMfIxSOPYp92i+XZ45LKZ8hm7RP31tFlb7oSBrw+1YCvHxO99
         r5oIFKmUY4yZQVHplXHkaHj6pgLoj4x6zX3tAjhcz25AUwI5HLPJIt0qgtss0f+sen54
         QSLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908645; x=1797513445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=;
        b=gzHxmkDylNagogOyPm+b/L4GeF/6vnizGVnyYBNQYKDIrrtqVi/7IqhOklcWI/Gc18
         IfZpyep4JjPRgTxxKVSlgidcKu2yiqch2NEDU6a95+z4shurw4YlHFuLZBTeGC3D1KVT
         cIvf0EhaQfYM7l8mH29jv3WgHXaZ0EVJ+OBqWuqmkQ/Mk7OPcTxUBzDB01Mmm8NungER
         yqb9ZkbQBDuK26sqLAhx8j3a+OjOw5f+cVrxGNXHjEp+cIRBI37aOoSCPcy/h4H/8tsY
         3SpwhzcC5GmFgMhUZTdNDl0emdLIR10ELXJKzRRU8e1JAkIEtplEcyo74VmVSw3QFDBS
         +eFQ==
X-Forwarded-Encrypted: i=1; AL+hErE04BFvTIt7PpPVaydMHEBT6/blLJEGkP9CDieXJuEPeCjfxBnAox3NQUTME+8bzsxt2x6PM75e/9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEArQj1UdpfIGmQul8bcFsToXl6bht+HFAHYR9SbgDtTBEMl6W
	XdtbCRyoOs1VQzdbNNb1DypGfP+AehcvSgxhBK6ZdItA+5Bp+l3APpZ1SqvqQEgmAo5BlTnYmbe
	FRgw6lQ6id+RuM1noSkZonKlIvTiiLU7zUDSp4uOZFhrxm0Yp3q4Gu4GPMS7UlCM=
X-Gm-Gg: AZFdTZfvgxqyY3RXe8C6WMr4Ws3h/ieyDci67UY29jHr+sGU9v4km6iP588OOVOBojp
	KUCqR/YlMk3zr385G4TlV14zuU17Zc++l2S8pQODeURa1YPL7Aab35wUeRXVbhPuhGXCsoh/UW4
	eQlrnmjLBdGRGVv5ApChi0z5Xc5QIuS88E8G3dCFygDtRdjdsyRzWCRUq5uE366VhmegmuDYEhb
	m+XJd9K0+tz1dYyRtEvcYgfYI//OFWXeGh+7eYcwAgppbNrnQdNYjSmWEQ+/8+Pfu36+fG0+1qO
	OUJDnGkqu9RDrDgCd/htixnLagDk1+vPJxPFpZqVyf7ge4TlqTvD2qbnVeO+/2z5MaK6i/ZUJWi
	WLCbPNM03d0BdLx05GEECcnk/zM0jYF0z93EdBYa/H8Ep7WlzqSSwmiiPe1dyGr2UDHzP3YQ=
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr2849347e0c.0.1796908645483;
        Thu, 10 Dec 2026 05:17:25 -0800 (PST)
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr2849265e0c.0.1796908644493;
        Thu, 10 Dec 2026 05:17:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc8c35sm189177066b.27.2026.12.10.05.17.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:17:23 -0800 (PST)
Message-ID: <b547be19-a84e-4890-b5a2-647e7b997a0e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:17:21 +0100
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
Subject: Re: [PATCH v2 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free
 on unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, andersson@kernel.org,
        sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        ansuelsmth@gmail.com, quic_srichara@quicinc.com
Cc: abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aa666 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Majv_eK08wIjgzjlVJMA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: xSi65N4-fudYkdKc-InjwCbsiO-aicFr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX+I7xwhEgKg/j
 c3jpxxmNNJ2LSfzjalAXVjoIyhnVLo2rgu7ofSre/HhaubPCdtcybsdvtgRkDt+A0ADynjXa5qx
 8A2wrPZsx9PwKlZCq6vBPE3uv7vB8Oh0InrYA7r4OsMA31234ski/EUSo1a/TYo2V/uNHhnhgSB
 0aK13bdd8l/SBQ8sA9zdY30Kr1VdOzG9m93QkY8xHlYd60AOIMKlfTQbjOyWg5l8kSRetmg8FQr
 3YN7gatq4A1//yxl94N8mawvG/pWTDKu1yBU7fdpr76I67uTPqTsCbk+DOrOaUgFeIVZ3z1CFzV
 phVzFfJoGIeCbtnC3XeHVnQBs50IPm/ghFpzw0Q7KE9zybXdK6rDuIXxQY6pNpLXGpZbUP6CN1c
 Dbni+rF7TZ3eE/tw29DO7yU/N5HRUA4QpNI4kJIhFXYTCnxcGSeH/lM0yfjkW5VncRi4SmDH/cm
 IXvNbWAbU91mVW8RJmg==
X-Proofpoint-GUID: xSi65N4-fudYkdKc-InjwCbsiO-aicFr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX51QvcnebrDrR
 M/AZSoCTwiU0XpJcoKZmuxPD2GrdMHW8lXfZzoTzIF6CRE2UOJqal1QaJ4tOvJET2dhzE2qpCLL
 vJMzQKI3541x5Hz84v9FIcFW8AgO+xI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

On 12/10/26 2:08 PM, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Use devm_of_clk_add_hw_provider() to remove the provider before
> unregistering the mux.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
