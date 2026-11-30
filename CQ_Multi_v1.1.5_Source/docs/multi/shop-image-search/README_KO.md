# 상점 이미지 검색 동일 버전 개선

버전 이름 1.0.8 / 설치 코드 10010을 유지합니다. 원본 품목 PNG 8개와 기존 farm core Smali는 바꾸지 않았습니다. 상점으로 확인된 화면의 품목만 새 foreground matcher로 보완합니다.

`results.json`은 원본 core와 수정 adapter를 같은 독립 시험 이미지에 적용한 결과입니다. 변형한 품목 40개 중 원본은 4개, 수정본은 40개를 찾았습니다. 상품 없음·다른 상품·상충 증거·화면 제한 27개도 통과했습니다. 시험 이미지는 합성 변형이며 실기기 구매 완료 기록이 아닙니다.

재검사:

- `python3 tools/test_multi_shop_matching.py`: 299개 검증, 경계 크기·중간 비율·단색·모호한 작은 그림·유한 점수·기존 증거 유지 확인
- `python3 tools/test_multi_shop_item_integration.py`: 실제 원본 APK core와 수정 adapter의 67개 독립 사례, 562개 검증
- `python3 build.py --tests-only`: 전체 멀티 앱 회귀검사

그림의 체크무늬 부분은 비교에서 제외한 픽셀이고, 초록색 사각형은 실제 matcher가 반환한 템플릿 위치입니다. 사각형과 품목 결과는 별개입니다. 상충하는 후보가 있으면 구매 종류는 미확인으로 남깁니다. 점수는 확률이 아닙니다.

가로·세로 70~150% 범위를 각각 검색하며 아이콘은 5% 간격, 글자는 가로의 모든 정수 픽셀 폭과 세로 5% 간격을 사용합니다. 실행 시작 시 두 adapter를 기존 자료 로딩 worker에서 각각 준비합니다. 데스크톱 JVM에서 준비 후 adapter 시간은 중앙값 약111ms, p95 약465ms, 최대 약670ms였습니다. 휴대폰 성능과 실제 구매 완료는 확인하지 않았습니다.

비교 그림을 다시 만들려면 위 독립 검사를 실행한 뒤, 컴파일된 matcher와 원본 core JAR를 classpath에 넣어 `tools/ExportShopMasks.java`로 `build/shop-item-integration-tests/masks`에 마스크를 내보냅니다. 이후 `tools/render_shop_match_comparison.py --font /path/to/Korean-font.otf --output /path/to/comparison.png`를 실행합니다.
