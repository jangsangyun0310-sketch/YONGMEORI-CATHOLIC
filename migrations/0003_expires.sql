-- 기간이 정해진 공지·팝업을 자동으로 내린다 (2026-12-06 사용자 요청: "25일 지나면 알아서 삭제")
-- expires: 이 날짜(한국 시간)까지 보이고 다음 날부터 안 보임. 빈 값이면 계속 보임.
-- 지난 공지는 매일 밤 오늘의 말씀 갱신 때 지우고, 지난 팝업은 끔. 그 전이라도 화면에는 바로 안 나옴.
ALTER TABLE notices ADD COLUMN expires TEXT NOT NULL DEFAULT '' CHECK (expires = '' OR expires GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]');
ALTER TABLE announce ADD COLUMN expires TEXT NOT NULL DEFAULT '' CHECK (expires = '' OR expires GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]');
