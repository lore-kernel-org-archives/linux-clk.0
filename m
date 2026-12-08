Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706609;
	b=sK24Ku+zBMUS9dHt697kiDr98x27oCrD8ztjLjEkN3WifYRiEfbFpgoZJvk3ulgJ86+g
	 wyL7raRG+U7N9xB25gJjL+G1pAecZ8r4J+reSpZs/Mlkl/ne4nA8vZCgKNjMy95n/WWlw
	 n+ezRVFdc7NY2LuEt0dFb3oPtl7chF0OCx/oh5KTJ/pLxmkxx9YymTYUEaFu5ikdmvso7
	 kIgEq1wGsL9xQE9iE5W8cMwrNGIFfMvfF7NZByv/JPSPACWnkWxiVUDBcbjL9jGUftb54
	 CF2m7F/AG38OBM1meVG6IlgBa/i2QRDHrLC+NTz3ozazFvJDsNdulovB7PYwbBdNjBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706609;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bYJV/bXFFYYu5/F932yXVo0P0bZ1joUUE05sfJdnMHc=;
	b=eDcgAHVyxoJ9JrIjBb9CFXR7wfC6l88cALh84NZN8VmGPLjJCTI2XsF6Wgd74F1GXfYv
	 a/m0ZKdihtwtMflqi3wfF04lspgBVOtVGKJ+Lpcr098+Gxc+8ZZKrNpbE1DcwF45qV4dh
	 YukrQT5mhdFVAsk3+FK6cp0IyVE2Bty5kC6CsdU/eFJaMoN/uiuZJhRfEE509XQjEkgfX
	 ZsMywIIQDjddJ+02pKWtN8P+Ur795pCW2vm53VhM+mtsQl/4eJlJRxEBc0NnaA0P3LRYr
	 CTrux+mQp4kH+MhPTKUiTBCbHRxJWy8ZbYlM1aJiwHSoP2M4AIprOYeQrg6QD5crsyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CmyvLyMH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.5
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azolkn19010005.outbound.protection.outlook.com [52.103.12.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D123606A31D;
	Tue,  8 Dec 2026 05:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CmyvLyMH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sLcSAaK7EVJnVjz1hzx+SE/H+/Itp/h7hHW9lYhMAjih+nJoBn8c/GjNBfe+R7eKPUbv0VmRleBbb333pMzYB82Zdg4Z1s3hWMA/hfY0aywr+G+3ZbWRWwBevNs9kvq1MdxIswj+nKTBAwJd3GRWMEbt5Tzj3V2o3ZLdTADRO+vrLq8128T87YjekfspLo+W4ggd7MBWlGLpWyWmveNrAGl4q/Pe3OJhqxfTFbVca539n9yQsO0buTMU3yd2ebEkBKgluZwRaf1OXXaiF2UdOtNo4bwVY1r5OI44S857mE2DqZxzAJ6lEjaBJGeoDoy2k/oygvhtNw0zjCL41rOsLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bYJV/bXFFYYu5/F932yXVo0P0bZ1joUUE05sfJdnMHc=;
 b=NBdb7oXyuhZIYzBAIYQ5bJN2enbQ5qY/GI+kA4g+wMKM6EgK10FvoIRx76aQeZFhbc2oY3U6BcyktQcLTm8cSrVHse0965kFRr/kMGMMMIdYgc32Ys3Gu1Z7bK5jLdNmKzvK0NxTn297tJPZewpAeF8ooefvBk1dxsfc2/BvVtS4yqa9RoB5iT7LT3tT8j8bihBAqFZM0bsPc43K8qzrYOxXfMQdlz+6vBDmMULjRaGsZimr9BV4lhiZQCzOdAJ+Ps/56PnwoRCABQaUIXirQYKTSWu64srHbDnFIYOAPjHSxYbFq4uBqHCs4Hz9T3gGXMa8aO7yYR3Pw2iai4E/Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bYJV/bXFFYYu5/F932yXVo0P0bZ1joUUE05sfJdnMHc=;
 b=CmyvLyMH0Zt161t/RDgR39pZgsTbRicuU4VQZ0lDtGe6JcBIv9KY4LFR5AfoJ/6GYbcMS8kKGoFwYMSlMJKV8mG4HWTTr+jypTCsgzySeEHHp172dvtsLr5eVKMhVRoAzeiT+YXLVLdYdzopJZGilN1qU8XfVx2n+IbyawKmuZ4Y6JHeeFcSZ49GzmzCKcykoTbCiC0CHI92EOLc+jAsCXpjoM+IntBt93lHQWGcRaN3IPFxAsV9jZpn1Uinx6tYF0FlljqYBbJMtqpRvlHoAQfLvWny3abW6HGXv0ul7VlsZHiFsWDvwpIPJFnIqmA9mIhBTlnsFLDKF9Bq9s0SvQ==
Received: from DS4PR19MB265437.namprd19.prod.outlook.com (2603:10b6:8:50b::7)
 by IA0PPF2080F00C5.namprd19.prod.outlook.com (2603:10b6:20f:fc04::c90) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:10:05 +0000
Received: from DS4PR19MB265437.namprd19.prod.outlook.com
 ([fe80::a970:5174:5385:c077]) by DS4PR19MB265437.namprd19.prod.outlook.com
 ([fe80::a970:5174:5385:c077%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 05:10:05 +0000
Message-ID:
 <DS4PR19MB265437CB518DCC7BF88EF41A8F9D562@DS4PR19MB265437.namprd19.prod.outlook.com>
Date: Tue, 8 Dec 2026 09:09:57 +0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT] clk: qcom: gcc-ipq5018: pick the GMAC1 125 MHz config
 by the UNIPHY rate
To: Julius Bairaktaris <julius@bairaktaris.de>,
 Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Ziyang Huang <hzyitc@outlook.com>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129222951.2110053-1-julius@bairaktaris.de>
Content-Language: en-US
From: George Moussalem <george.moussalem@outlook.com>
In-Reply-To: <20261129222951.2110053-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DX0P273CA0076.AREP273.PROD.OUTLOOK.COM
 (2603:1086:300:5d::10) To DS4PR19MB265437.namprd19.prod.outlook.com
 (2603:10b6:8:50b::7)
X-Microsoft-Original-Message-ID:
 <b34f56b0-06e5-4231-8339-c2bdd3e2d508@outlook.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR19MB265437:EE_|IA0PPF2080F00C5:EE_
X-MS-Office365-Filtering-Correlation-Id: e97a0a27-89cf-4728-1bf8-08df54e98528
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|8060799015|6090799003|8022599003|37011999003|5072599009|23021999003|19110799012|25010399006|55001999006|24021099003|440099028|3412199025|3071699003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?R3h4V09xYXVMUkhOeVdUaXdhaWczY3hEK1FKQU5vZTBNTXJCMVcxWXVueUU2?=
 =?utf-8?B?TFpTTUlJUGdSL1lFKzdNMzBKai91cnRudDNYQ05yOEVRRXBpenpmcncxRGRr?=
 =?utf-8?B?NGVwb2cxNXNyWTZsVnBsaisyekhycVZ4dnJkQWd4b2NzU2g2M3R3RDJuYjNl?=
 =?utf-8?B?ZDhsMncvYTAxUWVvMUd1MlpaSUVpSW1JZml4TEpyODVMUzRDeGJxeCtJTEJQ?=
 =?utf-8?B?YzRVc2FnZWtPSEM0dFFZeVo5MDhhSVRNbHpQN1RJWDFaU09CSi85NGo2S2ZE?=
 =?utf-8?B?aEZQNlNlZ1JJYmdxbFVvTktQd3ZlL2cwWkVIbWc0ZkZ0RmdxYzNOUE9mNTJE?=
 =?utf-8?B?YWJyL2ZwTjVGY2RDZnVNMlFIMi9WUTFaM0VGOTVOR2hhempDa3JCZFNHQ1Yz?=
 =?utf-8?B?aXFRSkNaYlFoSm42YVU4ZGNJRmZhQ3BYT0dOcHFscnNJcXdpRUhOZ3hhUXRP?=
 =?utf-8?B?UnVjUlR3aFJaVTBCWlNqN05XWmVRcHhtREZDRlVIaW1XczA1aTYvelNhNGpn?=
 =?utf-8?B?RnlaSDJNS0lvdko4Y1A2Wmt4TnRoRFJZdVJadDJnZzY0YWR0VFBZU21udysz?=
 =?utf-8?B?eDBqY1ZYYmRSYjY0WXl3R05MZXl1bnNqc2xFcHNuRktMY1NSU1FXOGxlZ1dn?=
 =?utf-8?B?MkFCVDhKdFRaaDBqdUFqVXNLa1EreVlYYXUrNFlSbTFRdXdYNm9hNUtnelhS?=
 =?utf-8?B?WEc0ZU11MXU5azRJNU5LNS9HSXNpK2dJZmtEcmZucmJGMlpqWHFvUTN6QlI1?=
 =?utf-8?B?dHZJUDZ3YkhpeGlpeWhBR0RLSVdobnJHbWhsMUdZMnlDajZkTzNvdjJXWlF5?=
 =?utf-8?B?U01TSVQyWjNIR3dnSmdxTTlqa3pYZ2VkMTdWdzVsMWxwZzRxdHoxL2ZJUEc5?=
 =?utf-8?B?bzdmZjdtK1E5cURWSjlPZk1oTTMvdFk5RlRsUWZlWWl5WVhYMHgwYkFhWlAy?=
 =?utf-8?B?SUZnTk5HTzlBVGQ0SXorbGRkM2duS25xV3Z0Q0ZLekFRUzZDampIcG0rUmlq?=
 =?utf-8?B?dWl6OGNoWHZCeTZvcGZNeGhabXRrVVA3RzR2T3ZEY2h1c2FmQ1dTUjlHRFJ3?=
 =?utf-8?B?MXZGWWNyR2RhWHgxSmNpbXE2YTl0NVpybkRSVDc5Y0dzMTFKS3NXcHZFVDhC?=
 =?utf-8?B?UkNJUEZWWWd0d0szNGhaUEFURjZINC9mWE0vRFFtTkZPNnpZbGFMcDlha3pS?=
 =?utf-8?B?WENieWpLTHVNTGFDd0xXdWl0M1VGZGl6bEI3Z0hicTlZdWc4bXJEUWhiSTEw?=
 =?utf-8?B?bVBrOTNqaVcwMVYrTkF0d0xmb2F0VlRyV2JmVkZKUDYzck9hQ3pyWDJSMWFN?=
 =?utf-8?B?Q1E4NUNXMUFjaXUrOFNFR2w4SUIzSCtXME5xYzJiZkJMM2NQNUxpZVU2dUdu?=
 =?utf-8?B?S01nbEpjSnpMRFE9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WklOaVFTR21DNmU1ZnFhV09ET3JMbDNPTmVKNGRiaHYvYjN6RzBEcFZVWkts?=
 =?utf-8?B?Umw4eGwvMUxRU3dtaEF3ZExmdXpDSXRoeUhhd2taeFUwT2x5Tk40c0g4NmEr?=
 =?utf-8?B?cC9kUmlic0NYYTFPbVNBaFVzUXY4WCtCWk5VNk1HQ0FFNnZWanl2UERIbFM1?=
 =?utf-8?B?ajRMYzQ5YXNLNTBFemxyKzRvZ0kxc2tJQkN5YzRBWGQxc1lNeUpMUlZTdlB1?=
 =?utf-8?B?Y3VQVEpBQWJCVTZLOXRuWGZBSWg3b1VRRHovWExWbFE4T25hdHltSk1Kb0gz?=
 =?utf-8?B?T3M0MElkN2xlUS9hSStvVlZSMkpZWjFMUVZ0ZUtVUThiYmNIU2F5aUdsOTVZ?=
 =?utf-8?B?QjZsbGxsR0xuejBReCtWQVhSSEVXUlJlMUh6ZDlmYXBnOEZaYXZaVjhEVTJN?=
 =?utf-8?B?eVV1WlQwaHNMRTE3anZaQ2Zod1BubzE0eG1ZSDdLaDl2MnJmcXFlWUwyU21M?=
 =?utf-8?B?bUdGMUlrZzRPRmlQZ0dBRDRSMDFXYUZ0RlRuN2FlNXRUelVPbzkrSVZMUHJZ?=
 =?utf-8?B?UVR0OSszTnQ4VTVBSGhaWG9uYUloRzhxTlVsaUlTSU1McEl1TjdXZEt3UkRk?=
 =?utf-8?B?RUZaK1JJVWtjQ0ppYUt3UzRpVVdCRDRqUXRnejMzSWpwTm9aY3RrUk5hWTFC?=
 =?utf-8?B?ZmhmNEwzdU1tRE9QWFFEd2RSVytHSFpVQXlhZkd0eVIzMHl3ZllpRWFVQjJ5?=
 =?utf-8?B?STBhZnVRRzhVWDE2N0VyRXhJaGVCTTA2VVBnYTM2Zk9VVDcvNzRqb00wUVVB?=
 =?utf-8?B?T1hOTE5lbGpTQTdGRXBEQnFJTktUVWxrVk1BOFdVZ0dVazFlamhrc2F5T0VL?=
 =?utf-8?B?TGJYMWQrNGhPUXNLRjhtTVB4a29vQklGdEltY0VtdWQwOEJPSVh4NUdaMFk3?=
 =?utf-8?B?Tjd1TGg0VmNXSGoxM0xqN21ULzdiK2ZpSUdBUWhjdkliSEZ2NFBRSkM5UjND?=
 =?utf-8?B?Z0NWUGxpV2NHV1BPZkF4aUszeDJRUUpPalMrQU9JQTFZSjIvalJwc1g2S0pG?=
 =?utf-8?B?aHVzdWdabStUTDR6ZEZGUjNPWThDY1NTcWUzcEFmajhnS2JaNFFzMEsxeURm?=
 =?utf-8?B?MUU5OHpEZy82OTc0d0UyTENJdENsMTg1enk0bGtGdW9XNmtmR2l0UHAvYUQv?=
 =?utf-8?B?ZWF2aDV1YlZ1U0FRMHdjdU16Kyt6OE1JMlFySGlDcGoxMGtCMUlycGlOWW1W?=
 =?utf-8?B?VEFPREZjTU5DelNOT1JheUgwVEVmMzhmcE41bEtKWkJ4bDZ6ellsNUNDTTcx?=
 =?utf-8?B?NG4wOWFSVTNNemg5NTVubnhuSEVtcklyK1JCRnBoU0hJQ2xzUmpINXArY1Ix?=
 =?utf-8?B?dVVDYVVnSlF6MWdmUlRnMllQbkJkaWx0bHdPT1piNUFKR2Z4NU1BalgyNXFS?=
 =?utf-8?B?Q1Z4bUVFbTFoRFNWMyt5Yk04U0NWeVcxM0xUaHdQZ1ZKQldCYTd2aEZrNVAx?=
 =?utf-8?B?bVdRcGxHWDEvK2F1eENEeTlZQlhyQ1p6V0l6TWdvZU5mdXc5TVh3YjJHdDB2?=
 =?utf-8?B?N2NLSkhZT1V1eUZZTnBRQWdJOTlnYlBBMlE5K2UzS21OUkFYazY3eHozU3pH?=
 =?utf-8?B?OWVzMUxsREhVRWZNOFhjU0J6bEpSekNGU2twQ3dRbFV3NE93THlrbzg2cWx4?=
 =?utf-8?B?TnBrS05LU3dOSjU4M1poSzFXVFdtK3NUeGZ4VCtvdHVUd3JXbksyQTVtNy85?=
 =?utf-8?B?MU9BcVdhNEZBc1A5MzhuWENCRDNGeHpWQmpyRFRGejB0NnhPbHRJQlRwVERQ?=
 =?utf-8?B?M1MzVFFodUtLV25mMlZWejNUa1lJS3BDL1FKejdscnJUaGp3dWF2T2Iya2ZU?=
 =?utf-8?B?UE1JK2w2UEZnQ3BtVmplcml6RDRNUVFma1NPR2hVZXZKcHArNVBYcGlCUlhM?=
 =?utf-8?B?M2xUTXNCcG5BYU43cyt5cDdibFY5bmxHclZ0eUtzd3VGanc9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e97a0a27-89cf-4728-1bf8-08df54e98528
X-MS-Exchange-CrossTenant-AuthSource: DS4PR19MB265437.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:10:05.5160
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF2080F00C5

On 11/30/26 02:29, Julius Bairaktaris wrote:
> The GMAC1 RX and TX frequency tables list 125 MHz twice: UNIPHY / 2.5
> for a UNIPHY at 312.5 MHz (2500BASE-X) and UNIPHY / 1 for a UNIPHY at
> 125 MHz (SGMII). With a plain freq_tbl and clk_rcg2_ops,
> qcom_find_freq() returns the first entry whose rate is not below the
> request, so the second entry is never used: at 1000 Mbps in SGMII the
> RCG divides the 125 MHz UNIPHY clock by 2.5 and gives the MAC 50 MHz.
> 
> Describe both configs under one 125 MHz entry of a freq_multi_tbl and
> switch the two RCGs to clk_rcg2_fm_ops, as gcc-ipq8074 does for its
> port 5 and port 6 clocks. __clk_rcg2_select_conf() then takes the
> config whose output from the parent's current rate equals the request,
> which is UNIPHY / 1 in SGMII and UNIPHY / 2.5 in 2500BASE-X.
> 
> Fixes: e3fdbef1bab8 ("clk: qcom: Add Global Clock controller (GCC) driver for IPQ5018")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
Tested successfully on OpenWrt on Linksys MX2000 and MR5500 where we
previously had to remove the following entry to make it work:

-	F(125000000, P_UNIPHY_RX, 2.5, 0, 0),

Now, this isn't required anymore. Thanks Julius!

Tested-by: George Moussalem <george.moussalem@outlook.com>

Best regards,
George
