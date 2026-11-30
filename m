Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033917;
	b=VajJX49NZuXIWK6AgSP4N08Ff5m5MrohE8KVVd9uVJmqKrO1imju0hcpbIvjbHF5cC/O
	 FZxYHKU6SRNof1BP1NXG8ecAblmIX3xE9qir31E8LyJ9owY4G8rcAm0a1DpG0FQYzkLEz
	 RZKDy6OLGfUJ/f1KCB5mk6Rpl+vtlRL1tYiRaIDrfa0UN8Gc+hIrLOaRhwhN2Ti/wgp+m
	 MjoIXpgTsetK+3JydZ6Ih8kUDkme+6FDIqt0fN+Yl0qCpOskOQN30MCWzESc8RNV9ULP4
	 z0KPDUVaMH7nDMF3Mdand1q41JNd8J4c9UfeKSc34+zAe2PYnP/9L6Cikv1EWFps2Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033917;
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
	bh=yqkGi+akaIeSGoGto2xIMmTR+7sxsSGOYdcOOUb23tQ=;
	b=BVp9Js7/AqZIJyKHyo5W0xVkedAdiNo2G26OIMPm9oTeVn9LMyHX1E5NmvfGwgp2h7hN
	 4NC79uE2C7aFSA6DbT3QuT/7FJuMDMDNn2o7whzQTU1eCakEi7sC/FPwW/2cPlMxU774G
	 +obZwtMOzcXyfE9gST9f4QvVcwP/IHaYBm8tVJjcj6wyocuTRn/bpzo74oIB/OVANtUge
	 RHifuCVnhdzj1J/xni5vMblzkTXz/+Vda69opao3Wu/it81betjVG71hkCHQ+RiUzie7s
	 4IF2Ekq1JlfNvidksnQNC+Wr6L8Z/fk6IwbiIGygAAEhSzw/pD0OaCWXOQTtt6zPahA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OXI6f6uZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.68
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012068.outbound.protection.outlook.com [52.103.14.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E060A606A31C;
	Mon, 30 Nov 2026 10:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E060A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OXI6f6uZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UNmaa8C+ERaSjTsuYCSIQsnlxybxIjXdaA2n4UDE8gLH8fF3wjv10/iWh0RiGL7msCqmo4XDTgqxs8mVIK8xflyAdUBJ5HiMX+O4CTnecQZnzP2G7yPaChfCNz4Tbl4qb/jBdVZ5mHKDuUm22x9R4bXfXj9CxS+Kzmfa0BnWqIbN6AzyyBVeflCzw4qXB+yFIfW1FxizpEm7ASMRyCD8/janfnjheEbZCRwmdUd88SR5mN5npsMEl+Qw3WHo78rStjHokPhAQ4CFfs3mi3AY2KCTGpoTGrljKmjiZ0LrEfbphKfni1tkIKjCnVavT8oK1b6IUalFfVj62HLc/ogC9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yqkGi+akaIeSGoGto2xIMmTR+7sxsSGOYdcOOUb23tQ=;
 b=DjR4bJz2LoQIFcDG1sy0dM5pQMrBTRRTBuc6aems1NjeaS9TIGZZ4CrbvJRtkGkRn60CiPdnDTmu6sUcfTb2iRcPa3pgGoEjDrX3oItXDabGucK3L8aQhYEcQgNpluVAwvW/6pEU5GJ4XtZC+RyAi6yMdRtjrnbORUReMjtleQaBYjH9ZoOYKpGNbfNpRykQhF3Pfin+99mc67OB6CRVtquGgCJ7g8dR4Wd14vxukvcJPT9ktlU5buRVg1xQAC9xXM6GJ6HSSWKWrvUrIRmwcJtq5k7IgAxQb+lqnWVgVgL65CqiB0pGEVHCY7v83QI+BX958l1Ec6LdSez8yrIFvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yqkGi+akaIeSGoGto2xIMmTR+7sxsSGOYdcOOUb23tQ=;
 b=OXI6f6uZ/R2mfwXrtnrxjjfsVRAFO/ddihvRK0Bl7uwZ5SUSofOro7zDD4axLCsH0IqLyp6V1hsNtxGvNT/Lt8JTRlekx+4BS1cZrBrCeQsfbEBeoayjIGZI5rfMq8wbPHwW0dfi0ddo02XfmA1PUbBimIiR2+GzdHT211nmhFFRRAQTN7Pv/EB3COIinEbQKS9ku0h73VxXJPG7obDCJTCuE/n0FdVNC18x9dLrz2tJ2UW3mPHzVQJcWQD2IcqErehQ92cwLPm1Yl/zyHjTv9bfknKmppUv2zoBec7PJaN5Jhny7OZKoNGWJLqBv3emZjd15OwleyOI2sFbO4aiCA==
Received: from LV2PR19MB797041.namprd19.prod.outlook.com
 (2603:10b6:408:415::11) by CHBPR19MB607220.namprd19.prod.outlook.com
 (2603:10b6:610:423::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:18:35 +0000
Received: from LV2PR19MB797041.namprd19.prod.outlook.com
 ([fe80::624f:f239:4d56:7458]) by LV2PR19MB797041.namprd19.prod.outlook.com
 ([fe80::624f:f239:4d56:7458%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 10:18:35 +0000
Message-ID:
 <LV2PR19MB797041691DEB65AD8206011D0D9D4E2@LV2PR19MB797041.namprd19.prod.outlook.com>
Date: Mon, 30 Nov 2026 14:18:28 +0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT] clk: qcom: gcc-ipq5018: assert SYS, RX and TX with
 the UNIPHY soft reset
To: Julius Bairaktaris <julius@bairaktaris.de>,
 Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261129235626.184587-1-julius@bairaktaris.de>
Content-Language: en-US
From: George Moussalem <george.moussalem@outlook.com>
In-Reply-To: <20261129235626.184587-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DX0P273CA0105.AREP273.PROD.OUTLOOK.COM
 (2603:1086:300:5c::16) To LV2PR19MB797041.namprd19.prod.outlook.com
 (2603:10b6:408:415::11)
X-Microsoft-Original-Message-ID:
 <a5b1fac5-9b9b-4a77-b262-f8c43065bbd1@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV2PR19MB797041:EE_|CHBPR19MB607220:EE_
X-MS-Office365-Filtering-Correlation-Id: 12f502e6-ce8d-43de-5e86-08df4ecb4aa6
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|24021099003|55001999006|25010399006|19110799012|23021999003|51005399006|37011999003|15080799012|6090799003|5072599009|21061999006|40105399003|19061999003|56899033|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?MkJLZ1lJTlJDc0Z5WFo5Z1QrWXByRWRueFhxSkJrcnFXdExMR0FHU3U1cy84?=
 =?utf-8?B?cHcrSEMxanJYRnZxN1pFdjdHOS9DeEMrdHkrTCs0U0EyNGhET0dwNnR4cWJK?=
 =?utf-8?B?NWUvUEJ2VUYzdUVrVmd3YkhRWlh3RDNjb004bkxBclVxVWJmQzl0VU1qNzZj?=
 =?utf-8?B?T094Z0pBaWNOczNnaE1GMW9uZWs1T1MwaWFXY29OWDVlZzU4SmtNdDlmdTlv?=
 =?utf-8?B?dGIyOU1YamNZeVJ1MDBENVVlWFNSeExtMk5OeDZ0ZHRQbHF4SCttQ2l0anN5?=
 =?utf-8?B?SGRhaUc4VDFpZ3o2UTMwN3p1eXNNdGpDbG9yeG5ZTnY3YjMyeEVGOFBGcTF1?=
 =?utf-8?B?U1A4VCtTYjdIS2IxZnA4RlhaVGtpUDR5amU4VUtZRWVvY1BGNjVWUVJvQ0ZJ?=
 =?utf-8?B?WU5QU0VWRjdvL2Q2aU1PMWVwdTNheEZKNENiOGVYcnBJa2hHOFV5b0FQT3F0?=
 =?utf-8?B?Nm9YZU1kWC9PNkVTYVNwYnUrMEk2Yi9xRktIRnFXdnVPOUVGdGdYU0JIZGJX?=
 =?utf-8?B?ZjgwdkhMaVJMOXEvU3lUK2JWUGNFSWYxSjljZDRTQit4VWpLS3YzTVliQmFt?=
 =?utf-8?B?cmJjS20zSUlFZk1CU1VZV0p6VFU3UytZSTZCS1hXVkw2T05aS3dtS3NRbnN1?=
 =?utf-8?B?cUt1bVV4ZlY5YUVXek5DMUFacWtOU2dma0hDZ056MzR2Y1E1c0FNa0RHTmdw?=
 =?utf-8?B?NkliYlR5K3hZQ3RUdTg2ZGV1WkdhVDA2aTk5aGR2TW4wWnE0amxuTE54Ri9h?=
 =?utf-8?B?bTJJdE5mYmNvVllMcU1mdW5RRUxJamt2R25xWmJwNVpDbmdWenVNR2wzenZX?=
 =?utf-8?B?ejRSSmhGRFA5enVqMEE2RW02UmdVcVZabElsSFJJa0l6dm9qN1UxKytDU0Nr?=
 =?utf-8?B?MWZMdm5mYmZ3LzVlZFAvb2ZrdC8rSnJ0N3Y2MEZ5TGJBVDM4amZFRmpnZWJm?=
 =?utf-8?B?bVh2dkh4N2dZYjNlWmkyMENFcVE5blM1cGo4aTFKQjllbDNjaUVWTmxxMFll?=
 =?utf-8?B?dGlYTUZKWlMrbzBob0lrOFJZYUhlKzYxQVhDOEJiVGsxRmc0UHoyUTYvSjY4?=
 =?utf-8?B?cUZaZnE5VWxhYmR3TmFlajZDQlZqNkkwWXNmanVtZThxUlNHTDVUNFo0NDRM?=
 =?utf-8?B?ZkwyQk5HWjRhMC9EdUFEUjBaV1pqMDZuWk0vUmJJNW1qelVmVXpKN2dwYTRx?=
 =?utf-8?B?K2NMazZXa1NIZ21uNVdiMEt1SzRQYnFOaVNkZjZoenBoTlhnL3EydHNYY0lQ?=
 =?utf-8?B?L2dBdkFOVDN1emprcHVGTm5BUGhMK2VsRVNiSnY0aEE4STdRaVBkeDF0aVh3?=
 =?utf-8?B?ZHFWU01CRTFMcmp1YUJ2QjZkLzB4YWZKbVAzSU83Y21TZm4rVjQyc2doZjN5?=
 =?utf-8?B?L09mbVRnTEk3MjNNcFNXMkFsL0lHSnBuNkQwaTNNUncwY3IvYWZRUHdzZktI?=
 =?utf-8?B?R2ZoRlI2Q3dxZGtTVkkyRTh4Q3VIeEdQdDlURVdBPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NUEyYkFHYUF3VGZETzdKSjRGS3hVenFkQzc5ejNBVmFjMGt5c0RQWUFEM0Q4?=
 =?utf-8?B?RnpycFhPN0xJWHZHcEpoVDl3bkg5bllpM0gvSHFxNURFVlcwSGp2WlA4bXpk?=
 =?utf-8?B?WUlyYTB4MlNJZzVQRCtPUXp1RUt6RWJiUDQyY2V5WlNtY0RUd3M1QitBTE9s?=
 =?utf-8?B?cFNXOHhkVmN3eG95bTlPWXM3Qll3a3dwVUpKdDdPeHdwUFZWM0Z4UThvQ1BQ?=
 =?utf-8?B?aldRUWN0QXEwQnZNdEtyWG1GZ0RhM3YyRTQzMmtIa2FRTVJLaThFSTVnOFo2?=
 =?utf-8?B?MUFDU2Y0V2NHRkZoYjRzdHNkY0ZtbTFwa0RodENNWUNyYVRvZUo5YVlQZUlE?=
 =?utf-8?B?RjZMNklWc0U1UVNWLy9WTnJCSUZJNE9sRUYrVmRLanUwYWhIaUliV21INm9u?=
 =?utf-8?B?bkVtRU1qQ21oanpsb05JQjEya0E3WXdkUzMrdzloT21hQ3RzdnBEMzhlMVhH?=
 =?utf-8?B?QUxjSHBpSi9QYlhlRVFDdy93cGsyQmliQi9wOUNibWVYRkdFdzQ2MVFHcXpY?=
 =?utf-8?B?VTdMZ29JeU8xWk9ieFZHTVNMcWZnVVE2bzFSRHlsb291RlZlY1JPblh6YzdW?=
 =?utf-8?B?Nlg2eHZLaGt0TG1jTDJiRzQwZy8xcVJoV25MVnVBOElhOFJmQ3p2c245aUk4?=
 =?utf-8?B?QzB3OVhYSFYxcGplUDQ2cVVpQ3c3cVBsdzBiRXV1OUJXSTFpd2d5M2ZMazVy?=
 =?utf-8?B?L3RvZmJQWEJ1TDJiS2txVXhKcXEyY1ZiM1hRYWdHd2VUVS9wYW9OaWNOTEd1?=
 =?utf-8?B?bVlKM2VLMG5jd240dlg2cXNjSlNvQmJaem8xYXgzU2trZzJzUXZhOENuUFRu?=
 =?utf-8?B?ck9KTmJpWXQzQ0hmL3dyaWxxNDREbUFXYUFBeHRnZjU5bnl4cjVUK0Zmb3F1?=
 =?utf-8?B?NHNlbTBnUnc5QjU3OTltL3JkMDRqY1BWVW0zWDB6eHgxYTNGNjFnSk4xQjFW?=
 =?utf-8?B?aXRTdS9teHorUUhqZ0VDMDRQQjhZQTN0N1kySjQ2RUF1SWI3dnZNWEJBWVRa?=
 =?utf-8?B?T3JTNEtBZHppRnFYNHJjY1dleVNqVnBXQW5oUVY3QkhMYjVJbWNYL1QzYzVD?=
 =?utf-8?B?SnJ1WDREMTNCOUVqOFpzTE5YVTZ1V0MzVkdidHJOT0Y2NVd0eVRtZXFiTWxj?=
 =?utf-8?B?MHlmL0N1eExPVGdKbmpTVXVGUXUwcFN3U1I2SVgzWC9oa2R6RnQ2S3FocmN2?=
 =?utf-8?B?bFUwL0taR0pvdC9oTWQ0SjVlQjZBbHpMa282QW1ZdGN4UmRhRjR0Q2dPQjBI?=
 =?utf-8?B?RFNDUk5VQUFING5zTlo5RDFaUThPWDRub29hQ2svSUVsT0JVcUhISmZWUXgy?=
 =?utf-8?B?OXpuS3Bad0t3OVYydythMkxUOWZ0L0JhZlJSWm93ZFpzRWs4cjN2WVpkN1VU?=
 =?utf-8?B?M2hodmRidTZ3Z0NFTEs5MDAxMzhhNE1XS2RwOGlWUHlkeHBraFZ5RE9CRjBW?=
 =?utf-8?B?TmVUc0pCVUs4cmlISHk5VlJtcmdkMy9CWUlCMlB3RnZQK2dnTThFTzc5eTVo?=
 =?utf-8?B?WTJjRzhHN3Rvdlo5K3NOM1EwdHR0VWJydDY3a2k0VUhyZGlSbkRCSjlNU1Nw?=
 =?utf-8?B?NXc2SmdwNnp1RTdlRVE4MGNoNGFLTEx2VFVHamw4aHI4azZTbGhlYkVGOUZu?=
 =?utf-8?B?TUg0cGVzWUVWN3BnZ3JpUGsrZWxta0J4SXpoYjNON2hhczRxWDB1RXNVVE5U?=
 =?utf-8?B?c0xpUHJJYWNlb0s3SWZuRDVHZjhNOXNpV1lvOTlHU3FvN0phZ0R4a1JPQXF0?=
 =?utf-8?B?YkFGLzJuam42WWRGR3l1cEJONXV0bXhyMGxCdGxOWG1hdEp3Ykc4MFkrNDNE?=
 =?utf-8?B?VGVuUkUwRW16ZkRabDNFcGNUNFNndzJiMFFsQmFSaU8yc2ZRL0ZUbzgzY3lL?=
 =?utf-8?B?MTdTL0o1eGlhYlMwQzJaZzVUZkJlcGo3VVBXckwyUGl5UFE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12f502e6-ce8d-43de-5e86-08df4ecb4aa6
X-MS-Exchange-CrossTenant-AuthSource: LV2PR19MB797041.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:18:34.9852
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR19MB607220

On 11/30/26 03:56, Julius Bairaktaris wrote:
> From: George Moussalem <george.moussalem@outlook.com>
> 
> GCC_UNIPHY_SOFT_RESET is mapped to bit 0 of 0x56104, which is the bit
> of GCC_UNIPHY_AHB_ARES. A consumer that asserts the soft reset of the
> UNIPHY therefore resets its AHB interface and leaves the SYS, RX and TX
> resets alone.
> 
> The soft reset is the combination of SYS (bit 1), RX (bit 4) and TX
> (bit 5), the same bits that GCC_UNIPHY1_SOFT_RESET uses on IPQ8074 and
> IPQ6018 for the UNIPHY at this register offset. Set that bitmask.
> 
> Fixes: e3fdbef1bab8 ("clk: qcom: Add Global Clock controller (GCC) driver for IPQ5018")
> Signed-off-by: George Moussalem <george.moussalem@outlook.com>
> [julius: reworded the commit message, used GENMASK() as gcc-ipq8074 does]
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> 
> Notes:
>     RFT: a run on an IPQ5018 board whose UNIPHY consumer asserts
>     GCC_UNIPHY_SOFT_RESET is welcome. OpenWrt's qualcommax target carries
>     this change as a local patch (from George), and its IPQ5018 UNIPHY PCS
>     node references this reset; I came across it while moving that target
>     to 7.4.
>     
>     qcom_reset_set_assert() uses .bitmask when it is set and BIT(.bit)
>     otherwise, so the entry as it is today toggles bit 0 only, the same bit
>     as GCC_UNIPHY_AHB_ARES two lines above.
>     
>     I used Claude (Anthropic) to help write these patches.
> 
>  drivers/clk/qcom/gcc-ipq5018.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq5018.c b/drivers/clk/qcom/gcc-ipq5018.c
> index 37ccdc44a8..d081c4d8b4 100644
> --- a/drivers/clk/qcom/gcc-ipq5018.c
> +++ b/drivers/clk/qcom/gcc-ipq5018.c
> @@ -3653,7 +3653,7 @@ static const struct qcom_reset_map gcc_ipq5018_resets[] = {
>  	[GCC_UNIPHY_SYS_ARES] = { 0x56104, 1 },
>  	[GCC_UNIPHY_RX_ARES] = { 0x56104, 4 },
>  	[GCC_UNIPHY_TX_ARES] = { 0x56104, 5 },
> -	[GCC_UNIPHY_SOFT_RESET] = {0x56104, 0 },
> +	[GCC_UNIPHY_SOFT_RESET] = { .reg = 0x56104, .bitmask = GENMASK(5, 4) | BIT(1) },

Acked-by: George Moussalem <george.moussalem@outlook.com>

>  	[GCC_USB0_BCR] = { 0x3e070, 0 },
>  	[GCC_USB0_PHY_BCR] = { 0x3e034, 0 },
>  	[GCC_WCSS_BCR] = { 0x18000, 0 },
> 
> base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f

Thanks,
George
