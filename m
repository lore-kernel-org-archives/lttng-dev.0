Received: from lists.lttng.org (lists.lttng.org [158.69.130.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44765606A336
	for <lttng-dev@archiver.kernel.org>; Wed, 11 Nov 2026 11:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.lttng.org header.i=@lists.lttng.org header.a=rsa-sha256 header.s=default header.b=mszgY9zz
ARC-Filter: OpenARC Filter v1.2.1 lists.lttng.org 4jPhBP4yd5z1Hb2
ARC-Seal: i=2; d=lists.lttng.org; s=arc1; a=rsa-sha256; cv=fail; t=1794396575;
	b=oGU8c3jm52cIzFekzHrBTYUdDaoJcEbtKSGArLP7ldRLm9MPRsaGFqI+wkEj/6kg7Wlx
	 c/oDnSWXng5PGsKdMFhsXFvCjYPc954ilbNmnLsd6eqEGWQJ3MXx90W9p8EwN1KVIrKYQ
	 eervd0Yuw3HWNTrl2pOGvjCzVEnMAPZ2zOvao48+z9iCrI5NoaxVrPeYZO6oc9Dm4V7/6
	 hJ7PWR0e8GDNpYt9CL91qsbYNBevXWNU9lxVGBxhLE0dt7r15G1WL4+yOcTKfh01JKkBc
	 sVBeFphdcJrZs2U9ly8Gtb7Yzh7quDldUqJHCRk6tIBs6nEbWEq0357H91PAPJtPSVg==
ARC-Message-Signature: i=2; d=lists.lttng.org; s=arc1; a=rsa-sha256;
	c=relaxed/simple; t=1794396575;
	h=DKIM-Signature:To:Subject:Date:Message-ID:MIME-Version:From:From;
	bh=W+aMiQnjlKAL6Vw0/WzxlY0edH5eyIetRWDVpB1E/f8=;
	b=bf9f+7AdLWqkn77NOdAARjOFq9w16Q8NVHiDteXKwbGhG23cf1twVOwZBNLd94to7c+U
	 b4QPu6jDKpboGRgN/Cg16Qfyl4saRiOijC5tBqsWWcAWCDrO6LK/eImi+mFjjAKpNl3oB
	 CsOH4znKfkG4zP+KPiGRrZ0SU+/iTMX5AmBzxJzUcuo97KY74kbfn+bPI0IlMToyV9cDo
	 /fIaQnCg35eCVHkgKDpdB8WDCOPP3GOXAJBf31P01XXlvvrA/j36yC/sh/CwMQSpeuVhi
	 fCzRTmYys2bW4h4HkdmFqcz8jS3ZBdKiuz0P/gRSQzdWiT6ng63cuDuyc526dmhCuZA==
ARC-Authentication-Results: i=2; lists.lttng.org; arc=fail smtp.remote-ip="::1"
DKIM-Filter: OpenDKIM Filter v2.11.0 lists.lttng.org 4jPhBP4yd5z1Hb2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lists.lttng.org;
	s=default; t=1794396575;
	bh=W+aMiQnjlKAL6Vw0/WzxlY0edH5eyIetRWDVpB1E/f8=;
	h=To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=mszgY9zzx0vDPPfU+PXk/YJf3DZC/0eQpVqqFNWdXQddwaNQPOaCj21yyApIVlQ63
	 K+AJ+6Y2x6O2QrpvyjsbtowvMkgHBBJrUsJEAqW+rYva0ThNZOAe9Z5HJvHuAIgp2U
	 ElbUyYoF+Kn6LZ4gyGn9j5gKIzdJSYPeTUw2AzgAhuz1xTt/VFOgkjE3avVXQXydA0
	 3fzycFtpz5riIfr4wg4jeZ98VBxtXuNrc8PxoECX6wOQHxACsjmu+jlWB3CxVqxO6/
	 InjrulYgwSlbZy0HjtJEZ/Y/vrO/jBBlddqwfa2BiAfUuwBWi4yYOpRcSugrnnrztK
	 WWqdq/zgjazPg==
Received: from lists-lttng01.efficios.com (localhost [IPv6:::1])
	by lists.lttng.org (Postfix) with ESMTP id 4jPhBP4yd5z1Hb2;
	Wed, 11 Nov 2026 06:29:33 -0500 (EST)
ARC-Filter: OpenARC Filter v1.2.1 lists.lttng.org 4jPhBL67dxz1HyM
DKIM-Filter: OpenDKIM Filter v2.11.0 lists.lttng.org 4jPhBL67dxz1HyM
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013051.outbound.protection.outlook.com [52.101.72.51])
 by lists.lttng.org (Postfix) with ESMTPS id 4jPhBL67dxz1HyM
 for <lttng-dev@lists.lttng.org>; Wed, 11 Nov 2026 06:29:30 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nWgCwLmxuZWiqNbTHZ4Erqh/ouzvqtFp/Ay+eIyh+4iahU/cQZC0OLq3/wBfKANoLnwJX9B2V2pSp9WIaEULg2QaaSD1rdLOHisOW6fr/o+WwGXTPdHfj8eugTALwezCII2k3PawidOhnbDLpsqgS2LrZBhTuAQNIYTuYYY9sPSR+SCt5fhpdRIeADl7AcaHX9UgNoTrqWONSv4ScFdPksWbdrw7VXrsdbrMqx0fEtzyh21N4Yn16YZkATXjdZg3HSg2o2I+dcaDqwyJfxaNka5EfNomNSceRE4j57Kwwq6wiIu9Xfv0UP+Xs7SFfjs975Wukpd7dAFsLBrezb6/jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W+aMiQnjlKAL6Vw0/WzxlY0edH5eyIetRWDVpB1E/f8=;
 b=fkSDrNFK28nCmPIftqRxGtV6l1FVGzieiY+Y/RZ4wrD5m+OKIWZ7s+PmbDhwWBcpF08PhRtit+6LK0NQzaiHMGnSysE9TCWEktxhrRtR2m4Lx0S6UcoE6P3KDOZFoO03GaadTAyst0s1t54rTDrjRa7itltasG5iuESF9hNzCDGyZux//1JSUxF82CkhuDSkdBBvI+18yClmZigSxKFseiPZE17fo0MgJE+GA7IpOD7ERxeaHuIPz47n4l6fh8IF9JOwBkk707Do5VHQyqjKHIuQwZYyAvjs/gunQj42C7w2hmFiBWQ27uVzWbr43ijP8qEgH3XnHPnNIGmt3K4j9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17e::10)
 by AM0PR10MB9621.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:742::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Wed, 11 Nov
 2026 11:29:27 +0000
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c]) by AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c%3]) with mapi id 15.21.0615.007; Wed, 11 Nov 2026
 11:29:27 +0000
To: "Moessbauer, Felix via lttng-dev" <lttng-dev@lists.lttng.org>
Subject: =?utf-8?B?QmFiZWx0cmFjZSAyLjE6IGZpbHRlci5sdHRuZy11dGlscy5kZWJ1Zy1pbmZv?=
 =?utf-8?B?IGFib3J0cyB1bmxlc3MgZXZlbnQgY2xhc3MgSURzIGFyZSAw4oCmbi0x?=
Thread-Topic: =?utf-8?B?QmFiZWx0cmFjZSAyLjE6IGZpbHRlci5sdHRuZy11dGlscy5kZWJ1Zy1pbmZv?=
 =?utf-8?B?IGFib3J0cyB1bmxlc3MgZXZlbnQgY2xhc3MgSURzIGFyZSAw4oCmbi0x?=
Thread-Index: AQHdcc/p2kWjh6ersEGoisi/QtafVA==
Date: Wed, 11 Nov 2026 11:29:27 +0000
Message-ID: <3099987ad95e28e63dc6b0ddd6776fb967c887da.camel@siemens.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.56.2-10+b1 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7PR10MB3956:EE_|AM0PR10MB9621:EE_
x-ms-office365-filtering-correlation-id: 3af2779a-435c-4f65-9b15-08df3fe70bb9
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|38070700021|261026121527099003|11063799006|261028144727099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|55112099003|18002099003|6133799003|10067099003;
x-microsoft-antispam-message-info: VtRUT0ldFywAyJIZUyMQ4sJrrPMRgUkEXnvyfCTZRGbx6QzRtTzHbHLzko8n5jpaOb2YQ+p76T3BxglHAOHV4DjGaXYulMdIaDgitk6iRLR0f865Fi7PtZplmsi//9CmDEfARufugSWZKTPs5N6P4DKa74tD56QpZXmga28KyfwHNwUWqQ9d/HJTM+1VweoaEaIrnGepLWvqkUhtNyIlPXUjZUZmLuKWUDN+GDT3zS/IjSBh4EuhphsAzoqIYAtMSeIGZn2jHJr+uAcd2/eEzuAlGwo+IJ1/O3S8mC0WZx7yE9WZb87/kDdA0WiZi3n9/uQdKk8uzaeMsWPogt9ZDbDolBK/FDqkk3Ibs6dsIufGyLqYQGyyoIsUER5BW4RenCPmprsf6AJMbtB1MT188SM01Q+VwEi6D19+I37ZSzZCqQWavPAiEXEgg32EEx57zdfXhQVEFaGTbU0jxr1T7Jz9epytR2b59ObhhhDecqYxcyd1QzFtZMJ4tBSNrPrC2Hs9f0kW4s3GCC8qUvmSh410kPR5nAMAlDptB8UsbPZEFFPXThRz/Epc/viqycjPbrlfw8iBjMSIeOVv5P46KpN2iEHpiN+qMqdbOytICCc0zyPVK4tFTpnSWwsn1Sl9bzVoYSIKx3kWp82qSAxdUju0x/F4KhjVMa3/L7Iv0Af0Fy5JpUKFVeTcy52YCeYD3U1jt2Calm+y5slVGNtkIPSDRvM//MvPpNu0dkjzngc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(38070700021)(261026121527099003)(11063799006)(261028144727099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(55112099003)(18002099003)(6133799003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TlRZQ1REc1pqZTJDR1d1YmZZTi9SdWxpSHdLSG4va0dCOVlGTnBUbWFHWlR4?=
 =?utf-8?B?czlQZWRpMW1qSHBYQVZkenJhSXFHMmlhNHN3dDgwWTh5Q3FqQnhhaXQxZGdI?=
 =?utf-8?B?eG8xeTNRbEUydXJWSndPZkhvN2FvSjdmdnMrR3R2YW80VFpsbWJqQXliV0lx?=
 =?utf-8?B?YjZpQmRERTlGQmxHU212aWt6TWVoY3lGaUJ0R05PSlNUNmxKcW9nOFkyZDda?=
 =?utf-8?B?Mk9UWXlFNFpweFBMM1RQbE1OTDkrc0lOSUJEQ1ZuWnVrSzdlNldxb2ZGMktD?=
 =?utf-8?B?eXpzWHlOVjREeVBRVzJQTUlzdTl2d2hkWFZRMTlXRFpaams0MmI2aEM0ckJ3?=
 =?utf-8?B?Zk1lYUg0TFd4ODBYb0Y4a2dQMGVyZDVTL3lSK0JSUFNodVZWVWRVcDdpZlpI?=
 =?utf-8?B?QWNKY0NFSno1Y0d4ZFVOUTM5SWdIRktKaDJTSmFvUjQvSlFneWdQZkxpNmxw?=
 =?utf-8?B?NTQzN1E1NXpjWGZIQUlGT0J5NjAyc3RNTy9XVmdSbE50TWl1ZU96Ri9naTc4?=
 =?utf-8?B?UVg0OVlrbHZMS2c1RWxPTjJqODFaMzBpOFVkSER5R3h5TWtxeFZFbEpvNWsw?=
 =?utf-8?B?Q3llSHR3cGgySXVTSlJMY2kxQ0RZcGlRNXREcWNweUgvdURuRkJrOGY0UWln?=
 =?utf-8?B?b3htN05TSjVjR2NEa0QzbEFJQjRicEpMKzNwMnBSMFU2K1JNMnBML1Y1VUJS?=
 =?utf-8?B?d2lPZFFYQWcxeU93VDVFSUNHSTZCMHVhZGxsN3gxRjRzVlMrdXU4Ui8wMzlK?=
 =?utf-8?B?VnhmVnlkRm1rOGlIVmlPK2xwUmU2cTFKNG5Edk1QRXFWQWFKMjRmU1hEOEFJ?=
 =?utf-8?B?MTBoMit5djVTMWdGVDRIQS9TZzUrVU9aQnhFa1FoNUxuYXFDYVl6blBsaEl6?=
 =?utf-8?B?NU9BMUN3eExhUnFqTDA4S25ROFlxTEQ3VHB2aXYzbWVGMU9DNVZzclB0Z3BV?=
 =?utf-8?B?eEprU1ljeG13azNvZkc0aDNPbmhiTzlERmgxYnhlTGJBc2twRVBES25QbWI2?=
 =?utf-8?B?ZEh2QUYxNE15OXRlWFhNZW16NzVDR1c0ZHpraTBEWXFDZ2FoS2RmQkJwR1Rs?=
 =?utf-8?B?eXMycmhMdlJpMXQwKyt1K0ZwS1A0MTRlVTZFWFNZVk1PYTJpb2RGSGxjc0hH?=
 =?utf-8?B?YXFFRElJSUtNV0p3c1NGbTJON2YwZDBjbHVwQUFBRTIrWE12SW5DUHJjblIz?=
 =?utf-8?B?QUwzSnhhaGFQYzVKRmtrWlR4NnBqUjQ4cldmeUhtbXZnNTBpa1RldVBkTW84?=
 =?utf-8?B?eGFmU01FMHdtTmpVbXBlUU1BUEVPRHpVTFNYUjFPSC9nMnQ1L0l0TFZXSGFv?=
 =?utf-8?B?RUVIVCsydi9sNzdEUUtrbXNxZVVacnp2R0VLT0loK2ZVM2I0Mkw2elpncjc3?=
 =?utf-8?B?OTFFRGxLc1ZreFd4d2hnZlFldU03TS9ZLzQ0T2xPMUo4RUdKaXZpL2xpL2E4?=
 =?utf-8?B?KzdYZStmYmxsa2NwL3dzY1Q0cnFsaXBZRitVaEZpR1lFdUpCQTZxTERHOXAx?=
 =?utf-8?B?OHpXNVZmRk9UNDlLK3Vhak43bHNyMzdSSFdhU3hLbmZ0U1VZdmVFUjYwZmtG?=
 =?utf-8?B?U0QrcE1aUmc1aG9KNXNZWmM4L1FCMzI0TWIvd0JsL0N5RkRuRlJyMVh3U2ZQ?=
 =?utf-8?B?ZFdickpYa2ZNTDJ6bWk0UXRhdndiSUEwREVrU2VUY0d6d29BajlTTHZEazla?=
 =?utf-8?B?R0VqMVZ5b3I5eld0Y1lDUS9MeEM1MzJsakxGNWxQVXRKdzM3b3lBWEtIUkVB?=
 =?utf-8?B?eEZtTVFQZ3dadHVXRVhzUEs4K1ljelhzUjBGNnFIeWptM0VBVnh1Z2hGTUEv?=
 =?utf-8?B?U1JJeDE5b3RUcEZnMHVibEV6c3VTNXdCWXpDK3VxM0RqcllObWR3UmNkWFlO?=
 =?utf-8?B?UHNXeklraDVSYTZLZVNIVTRGWm85bmdLbTd0R2NCUkt0QjdNM2dFemk2WlM2?=
 =?utf-8?B?YlZjZzdvN1VmZ2ZDMlhMdUZZOWZDaHpVM256OVl2T2thcCt5cDhBQSt3UDA4?=
 =?utf-8?B?ZW9ZRnljRElDb1FLek1KVTNJenB5RktwdXdKa1dpNlpIMk5OZStBS3dWaEFw?=
 =?utf-8?B?ejA4V0hkYzZLd0lGS0F1Q3hCSlJoTEljNjVJZWs0MHB6VEJYN1Q3UU5zY2Zk?=
 =?utf-8?B?Rk85S3F5U2E3ZDFwQlB5M0lNVXJPOWZoQTZDdFhHSFVwVVgzSWZncWVQT2E3?=
 =?utf-8?B?bG1BaFQzc21OWkRwZWEwWjRBUGt4OUJ0S1pFL1dmcUxEd0dONzliOGs3MUoy?=
 =?utf-8?B?TzNpMHlZMHg5SC9NNGxPUG16L1kvRy9wTFhKaGNyMm9NNEdYRHNMeEg1VTNF?=
 =?utf-8?B?N0M2OVYwL21PYWpsNDFXUEU3RUVqSDYvSXAycm54NjRWNkorUnBPdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2F060F061CAC2E43A90389E814DD2A6E@EURPRD10.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 3af2779a-435c-4f65-9b15-08df3fe70bb9
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Nov 2026 11:29:27.6348 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +yGSx9kgqc6uEPeKoH2jtFkdBc986EmBKjnWPguzTrTwTbn95jvmq2c5WptyttHvfEIPfUea/r7XKRN6p869exAcHExi252BxhzifEdYlFo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB9621
X-BeenThere: lttng-dev@lists.lttng.org
X-Mailman-Version: 2.1.39
Precedence: list
List-Id: LTTng development list <lttng-dev.lists.lttng.org>
List-Archive: <https://lists.lttng.org/pipermail/lttng-dev>
List-Post: <mailto:lttng-dev@lists.lttng.org>
List-Help: <mailto:lttng-dev-request@lists.lttng.org?subject=help>
List-Subscribe: <https://lists.lttng.org/cgi-bin/mailman/listinfo/lttng-dev>, 
 <mailto:lttng-dev-request@lists.lttng.org?subject=subscribe>
From: "Moessbauer, Felix via lttng-dev" <lttng-dev@lists.lttng.org>
Reply-To: "Moessbauer, Felix" <felix.moessbauer@siemens.com>
Sender: "lttng-dev" <lttng-dev-bounces@lists.lttng.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpJIGp1c3Qgc3R1bWJsZWQgdXBvbiB0aGUgZm9sbG93aW5nIGJ1ZyBpbiB0aGUgQmFiZWx0
cmFjZSAyLjEKZmlsdGVyLmx0dG5nLXV0aWxzLmRlYnVnLWluZm8gcGx1Z2luOgoKV2hlbiBwYXNz
aW5nIGEgdHJhY2UgKGUuZy4gYW4gYWxyZWFkeSBwcmUtZmlsdGVyZWQgb25lKSB3aXRoIGV2ZW50
CmNsYXNzZXMgd2l0aCBub24gc2VxdWVudGlhbCBldmVudCBpZHMsIHRoZSBwbHVnaW4gY3Jhc2hl
cyB3aXRoIHRoZQpmb2xsb3dpbmcgYXNzZXJ0aW9uOgoKcGx1Z2lucy9sdHRuZy11dGlscy9kZWJ1
Zy1pbmZvL3RyYWNlLWlyLW1hcHBpbmcuaHBwOjI0NjoKYm9ycm93X21ldGFkYXRhX21hcHNfZnJv
bV9pbnB1dF9ldmVudF9jbGFzcygpOiBBc3NlcnRpb24KYGluX2V2ZW50X2NsYXNzJyBmYWlsZWQu
CgpMVFRuZydzIG93biB0cmFjZXMgd29yaywgYmVjYXVzZSBMVFRuZyBudW1iZXJzIGV2ZW50IGNs
YXNzZXMgMC4uLm4gaW4KZWFjaCBzdHJlYW0gY2xhc3MuCgpUaGUgY2F1c2UgaXMgaW4gc3JjL3Bs
dWdpbnMvbHR0bmctdXRpbHMvZGVidWctaW5mby90cmFjZS1pci1tZXRhZGF0YS0KY29weS5jcHAs
IGNvcHlfc3RyZWFtX2NsYXNzX2NvbnRlbnQoKSAoYXJvdW5kIGxpbmVzIDQ0MuKAkzQ0NyBvbiBz
dGFibGUtCjIuMSksIHRoZSBsb29wIG92ZXIgYSBzdHJlYW0gY2xhc3MncyBldmVudCBjbGFzc2Vz
IGxvb2tzIHRoZW0gdXAgYnkgSUQKdXNpbmcgdGhlIGxvb3AgaW5kZXg6CmVjX251bWJlciA9IGJ0
X3N0cmVhbV9jbGFzc19nZXRfZXZlbnRfY2xhc3NfY291bnQoaW5fc3RyZWFtX2NsYXNzKTsKZm9y
IChlY19pZHggPSAwOyBlY19pZHggPCBlY19udW1iZXI7IGVjX2lkeCsrKSB7CiAgICBjb25zdCBi
dF9ldmVudF9jbGFzcyAqaW5fZXZlbnRfY2xhc3MgPQogICAgICAgIGJ0X3N0cmVhbV9jbGFzc19i
b3Jyb3dfZXZlbnRfY2xhc3NfYnlfaWRfY29uc3QoaW5fc3RyZWFtX2NsYXNzLAplY19pZHgpOwog
ICAgb3V0X2V2ZW50X2NsYXNzID0KdHJhY2VfaXJfbWFwcGluZ19ib3Jyb3dfbWFwcGVkX2V2ZW50
X2NsYXNzKGlyX21hcHMsIGluX2V2ZW50X2NsYXNzKTsKICAgIC4uLgoKQSBzaW1wbGUgZml4IGlz
IHRvIGxvb2t1cCB0aGUgZXZlbnQgY2xhc3MgdXAgYnkgaW5kZXg6CmNvbnN0IGJ0X2V2ZW50X2Ns
YXNzICppbl9ldmVudF9jbGFzcyA9CiAgICBidF9zdHJlYW1fY2xhc3NfYm9ycm93X2V2ZW50X2Ns
YXNzX2J5X2luZGV4X2NvbnN0KGluX3N0cmVhbV9jbGFzcywKZWNfaWR4KTsKCgpCZXN0IHJlZ2Fy
ZHMsCkZlbGl4IE1vZXNzYmF1ZXIgCgotLSAKU2llbWVucyBBRwpMaW51eCBFeHBlcnQgQ2VudGVy
CkZyaWVkcmljaC1MdWR3aWctQmF1ZXItU3RyLiAzCjg1NzQ4IEdhcmNoaW5nLCBHZXJtYW55Cgo=
