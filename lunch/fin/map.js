const container = document.getElementById("map");

// 지도 생성 (한 번만!)
const map = new kakao.maps.Map(container, {
  center: new kakao.maps.LatLng(37.570964, 126.983188),
  level: 4,
});

// 8개 마커 좌표
const markers = []; // ✅ 추가

const stores = [
  {
    name: "안래홍",
    type: "중식",
    lat: 37.571687,
    lng: 126.982666,
    rating: 4.1,
    img: "store/store_01.jpg",
    address: "서울 종로구 종로7길 43",
    phone: "02-739-8013",
  },
  {
    name: "한양중식",
    type: "중식",
    lat: 37.570751,
    lng: 126.983609,
    rating: 4.4,
    img: "store/store_02.jpg",
    address: "서울 종로구 종로 51 종로타워 지하 2층",
    phone: "070-4647-0230",
  },
  {
    name: "일심",
    type: "일식",
    lat: 37.571827,
    lng: 126.982225,
    rating: 4.3,
    img: "store/store_03.png",
    address: "서울 종로구 삼봉로 94 94빌딩 2층 204호",
    phone: "0507-1339-8470",
  },
  {
    name: "참치공방",
    type: "일식",
    lat: 37.570703,
    lng: 126.984243,
    rating: 3.6,
    img: "store/store_04.jpg",
    address: "서울 종로구 종로 9길 8 1층",
    phone: "02-732-8014",
  },
  {
    name: "장인닭갈비",
    type: "한식",
    lat: 37.568602,
    lng: 126.985864,
    rating: 4.4,
    img: "store/store_05.jpg",
    address: "서울 종로구 청계천로 73 1층",
    phone: "02-735-4468",
  },
  {
    name: "심경희라라랜드",
    type: "한식",
    lat: 37.572595,
    lng: 126.982468,
    rating: 4.4,
    img: "store/store_06.jpg",
    address: "서울 종로구 삼봉로 95 대성스카이렉스 1층 113-6호",
    phone: "02-730-8673",
  },
  {
    name: "스케줄오스테리아",
    type: "양식",
    lat: 37.568358,
    lng: 126.982279,
    rating: 4.0,
    img: "store/store_07.jpg",
    address: "서울 중구 남대문로 125 iM금융센터 2층 202호",
    phone: "0507-1456-0300",
    placeId: 255438897,
  },
  {
    name: "미도인 종로점",
    type: "양식",
    lat: 37.570757,
    lng: 126.983668,
    rating: 4.3,
    img: "store/store_08.png",
    address: "서울 종로구 종로 51 지하2층",
    phone: "02-720-5097",
  },
];
// ✅ 오버레이 1개만 만들고 재사용
const overlayEl = document.createElement("div");
overlayEl.className = "placeOverlay";

const overlay = new kakao.maps.CustomOverlay({
  content: overlayEl,
  position: map.getCenter(),
  xAnchor: 0.5,
  yAnchor: 1.35, // 마커 위로 뜨게 조절 (필요하면 1.2~1.6 사이로 조정)
});

function renderOverlay(store) {
  overlayEl.innerHTML = `
  <div class="head">
    <button class="closeBtn" type="button">×</button>
      <div class="title">${store.name ?? ""}</div>
      <div class="rating">★ ${store.rating ?? "-"}</div>
    </div>
    <div class="body">
      ${
        store.img
          ? `<div class="thumb">
               <img src="${store.img}" alt="${store.name}">
             </div>`
          : ""
      }
      <div class="meta">
        <div class="addr">${store.address ?? ""}</div>
        <div class="phone">${store.phone ?? ""}</div>
      </div>
    </div>
  `;

  const closeBtn = overlayEl.querySelector(".closeBtn");
  if (closeBtn) closeBtn.onclick = () => overlay.setMap(null);
}

stores.forEach((store) => {
  const marker = new kakao.maps.Marker({
    position: new kakao.maps.LatLng(store.lat, store.lng),
  });
  marker.setMap(map);

  markers.push({ marker, store }); // ✅ 추가

  kakao.maps.event.addListener(marker, "click", () => {
    renderOverlay(store);

    const pos = new kakao.maps.LatLng(store.lat, store.lng);
    overlay.setPosition(pos);
    overlay.setMap(map);
  });
});

const searchForm = document.querySelector(".main-search-box");
const searchInput = document.getElementById("mainSearchInput");

searchForm.addEventListener("submit", (e) => {
  e.preventDefault();
  const keyword = searchInput.value.trim().toLowerCase();

  // 검색어 없으면 전체 표시
  if (!keyword) {
    markers.forEach(({ marker }) => marker.setMap(map));
    overlay.setMap(null);
    return;
  }

  markers.forEach(({ marker, store }) => {
    const type = (store.type ?? "").toLowerCase();
    const name = (store.name ?? "").toLowerCase();
    const addr = (store.address ?? "").toLowerCase();

    const match =
      type.includes(keyword) ||
      name.includes(keyword) ||
      addr.includes(keyword);

    marker.setMap(match ? map : null);
  });

  overlay.setMap(null);
});

// (선택) 지도 빈 곳 클릭 시 닫기
kakao.maps.event.addListener(map, "click", () => overlay.setMap(null));
// 마커 찍기
kakao.maps.event.addListener(map, "click", function (mouseEvent) {
  const latlng = mouseEvent.latLng;

  console.log("위도:", latlng.getLat());
  console.log("경도:", latlng.getLng());
});
