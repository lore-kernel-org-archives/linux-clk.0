Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254575;
	b=ZQOrTAZfKNzTE+4Fom1D9B11PsHK5v3KudTM9PThIr1+h+fTH8HpNnvnjE+9v+zJEYpd
	 DWqV6+knGgwbyHHQEM6GS6j4H4fC92CmAJx1Qi6CovyqPs3sNQpPDDArZ2VuGPxFN8t+i
	 JDEeA+vMkg0q/SHBad1+yGnyP3ACKiC+0K2yG1lxmYx7Brrvf1nIgUrZRF34zHYafCf/1
	 SAL8HY6rgGGAgyjCXCBjRG776MJsCoaEyv+3hIyFrTSnnoTVBMfj6B+4g3XK3oWUS7Ns1
	 lJ12Uv4qooYX/9/HoDmd3q0Zmm9V+wI0lCf+uE++8TFZbJvD7EgetT10AF1mPkN2eUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
	b=2v9jVRiwndwvcT1IhHL1p4O+m9txYe5ZDgFzFJlVbqi+G4BQo6pOBgcSRUVQ3FYihSvQ
	 zX9QzySCExjGl6h7D073kW2liEjpvjD+5TfkVywoF7TlKQsonWHuXmC+bKAAvQ8kI06xD
	 J8TMEbCVrYukml71yXKPkyR5cjyx5NR7U+DYfrNiarXVposTkLsWG+6/m5vAmwMzK02E2
	 ZcxXGaOtE670e40Kr2b6RouL2UjCXHrZUQVxQTykPGFiS9pNzx6fqMAN4lyU4MHoK9o7d
	 JTd4cTaLuELsot6P8PrrRbCCEVPmCVualj+sJhodpjGKaKIVrvuIcivp6cCqNKMzgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EYQr/OCE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899EC606A32C
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EYQr/OCE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHDME039005
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:22:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tQ5P4CNaAeMu5n8YFfotkjAh
	kfZN3Wv2Ypd2ahbWY1U=; b=EYQr/OCEGLEhIEj5vhJwAaN2d2BBeys+hCZIlSIZ
	nRa2o1UCIHli0JMtNzamV6wWjjISnFk8xTJDTps+4sLzA0cKurSvmmMhrGuXS0co
	aNsG52HX0PhGxsxEpIFztunel9ptgb1WfgFbN8y+9Vc40VHxL9eGNrrNtS5K033L
	3gWVx9g84jLsnpWXG9Qfl5DIvnXyNFx60kXAZ1GtQM7suwHT6/mBkaTv5AM88KFT
	tK4Ol4KOR52Rp569eR8txkkxgn96d+tnXS/ZRS6g96d3cR1OrH5hMHnTm9QVjZaE
	9XC0XODlM+4K90KOurC3i65rV+92rO1QrHDl38CUgcjNCA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gykk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923e7acf45aso57276366d6.0
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254574; x=1797859374; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=gFi1KxfsWNPYmDqEetJZDm27gmoE7cU3G5uOvpOnTAL5NzQcV61qupsXMTdmBINs3J
         DsW7Lo0f9fJvsEWHmW39RPLvsowcVDRRGsZqdQafAg2O+HM8aqMmLjojS2BavzmAzXHW
         VnbzNouWC6nH0uzL7ywzAFBHb4tfYdsDLTbbSMFqitBVyje5ZbNugVLnZS5fXUR0iQID
         vQf0wXKndJRRZwTAKEbn4sThldbbyA0z4hrnwVPiCjdqDZkSXtoypyv6l9O2ZGn+lFE1
         bktLF0gM2fKre7bkXwnin3bxjLWlKGZsfZoY6e7o/8/cQq75pnpYXQTZX2B4LEFYsBIS
         CcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254574; x=1797859374;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=sl7F7BTD7ebdieHXbOw9BiN08k1Bl2fKwO6WTXMMY9Um3UzqGmTIonw2+T6maw/+pX
         P2ySPRPi/jIbDPOR7rlCDxWBmUjMjTXLK+XrIyudwlxZlip1Z2NzRT2zH1K8Eb1flePT
         fhD2O/jp7uFA46AaQUX76XmdcTZbLcprrHKrupkkea7Q75doXYa7Ks7LqTblCm3J8sf3
         pft4QuWjQXbLARep7pX/ZmF2RnU5gdA91EO2lJqJRxQ854TZ5xipdWKYG6MjkX9v/Uz4
         AsFPwLSVYs24BPLJq35gUDRNbDQj4vcPioRJotGDQ8Bt0Z1fxDBbp2xftmSP7SG3oNml
         /ABQ==
X-Forwarded-Encrypted: i=1; AL+hErFuVTOMAY7Rqhc/MPQvObpPsheRQt9EQE126iWrAOhqpvNcQjAiFCMYxeksQvvdH/ogve1NgvjsRig=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Uf8xkIjAsurDgeryUmhHiVvj5FBfMAK2ONlmItCZ9s4UNPYBC
	mUFcv7rqtI3fE8OVS/DIregYyWsqSq4pqXkaSw8kBsIIm+V6BF8ci+VxEb3qHanCq7gMHdYB07M
	JcIMIKobLcZ6PznyPujwa7dFXk75x4leQAdHwNGO3TfYNsG+smrgsgX0b83iVk0c=
X-Gm-Gg: AZFdTZdN7OwH7uy2kOVSXvtEbSSjHVt8NetH+ziHDSa7yULQ+9Grfd6AY0rBfjbSvgn
	ZPNlwIiu0aY/yHnISuiyICn+/UYmcpOwbXuLXpPMra8DpMJENzCJNNS3mXhH46Udk2YqtIx6zNL
	81mhAeAoIFgBJP3FXeNo9tFDwzttAOZv6pIR6XN+Ed/0LSw8BoA4SLvO+2UKuTRFwXfaZtGP2Pr
	ncj8nCfFEPRH6T3TI5+WczJeEM2CD4VrzXFcLbKVUxGc+TM5fHoPohtpChFq+EXj9g8oNF3ofX0
	i43aLZx56+bq3zFCMnyMxAdJWHy1dNQjPTVqgGYQNIWbEoNa8aLXM6PmWn+0s/tgzvcUyL7gQZ/
	JdcdEowzL5pkhSEIAhqAOtLEvGsmv+z0YLu8eJRqEVk0+VhaI5pZyrbryMyg//eGXNsZ6wC9bNA
	==
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208921cf.17.1797254573594;
        Mon, 14 Dec 2026 05:22:53 -0800 (PST)
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208511cf.17.1797254572917;
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm278616525e9.1.2026.12.14.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Date: Mon, 14 Dec 2026 15:22:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
Message-ID: <eewvgrizg2duy5fhjmbmblrqngcsmchp3ia64vvmjnrx4b7dtq@ozoyh7viaurf>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fedae cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 8yzptOWn7UzPWWSr8LiQ2nqt-jl3M8vS
X-Proofpoint-GUID: 8yzptOWn7UzPWWSr8LiQ2nqt-jl3M8vS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX3NMCb4BBVklg
 8eGd7hk2Dm03xNXSEqVe8nYoHHtAOC+P1tHGRSvQ24hzAxxXRzupiGpUW7FZisL8CDqoEZXqNJR
 IbXaSBe0dE5r/XonPsltjxY5KZj2GyPQqFhXe1jfR6/yTEqgg0LPhVDhmX+v2iX66UuJVXLlPmi
 xVgv0jElxoXEwaxtIhqZwWepeJuIhCwg6ANLolTXCYr7xUpt8cah/pxKGBdWXRTzfrdREX9kiyd
 7bDZmnMIfXh5CqlwDmOxdMuFD5gDwUZAg3suuaKGAa98egxgknZ22Dw4EjeL8wxGmJZ22br9xDh
 k2MDYfjCKxJpdTNieDXop8647joH1NJTXeadPaAP9Y4gyS5A0oDirPQnGvX3ueDFawlHWD0r26O
 TQjV4ReN59snUR/vnm3knfAJQoH0jRAFxEpj0qyvYN2p5hLNin87OMSX8T0OLXFY2BT68I/b7RO
 1RGeZcUY93fjuj1jDjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX51opot/se7Xy
 WoKXeTB/K7WJseQkRCSktldBt1XC7Q/s4dy/CiNbMzCQwuyF1fvXpiEYqr5wpDHiacOFFaple2n
 ZsoY3oUJTOIY7BrsYGKDpPlOmoxIPFU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 26-12-14 07:17:22, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
