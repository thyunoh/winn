package egovframework.wnn_consult.ftpload.web;

import com.jcraft.jsch.*;
import egovframework.wnn_consult.ftpload.service.SftpService;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.nio.file.Files;
import java.util.*;

@RestController
@RequestMapping("/sftp")
public class SftpController {

	private static final Logger log = LoggerFactory.getLogger(SftpController.class);
	
    private final SftpService sftpService;

    public SftpController(SftpService sftpService) {
        this.sftpService = sftpService;
    }
    // ✅ SFTP 연결 정보 (임시 하드코딩 – properties 방식 권장)
    
    private static final String SFTP_HOST = 
            System.getProperty("os.name", "").toLowerCase().startsWith("win")
            ? "114.108.153.178"
            : "localhost"; // 서버(Linux)에서는 localhost, 로컬(Windows)에서는 원격 IP
   
    private static final int    SFTP_PORT      = 22;
    private static final String SFTP_USER      = "winner";
    private static final String SFTP_PASSWORD  = "winner_20@%";
    private static final String BASE_DIRECTORY = "/home/winner/upload/";

    // ✅ 전역 에러 핸들링
    @RestControllerAdvice
    public static class GlobalRestExceptionHandler {
        // [2026-12-15] 요청 쪽 잘못(POST 전용 주소를 GET · 필수 파라미터 없음)은 서버 오류가 아니다.
        //  전부 500 으로 내보내 검색 로봇이 「서버 오류(5xx)」로 집계했다 → 405 / 400 으로 돌려준다.
        @ExceptionHandler(org.springframework.web.HttpRequestMethodNotSupportedException.class)
        public ResponseEntity<String> handleMethodNotSupported(org.springframework.web.HttpRequestMethodNotSupportedException e) {
            return ResponseEntity.status(405).body("허용되지 않는 요청 방식입니다: " + e.getMessage());
        }

        @ExceptionHandler(org.springframework.web.bind.MissingServletRequestParameterException.class)
        public ResponseEntity<String> handleMissingParam(org.springframework.web.bind.MissingServletRequestParameterException e) {
            return ResponseEntity.status(400).body("필수 요청 값이 없습니다: " + e.getMessage());
        }

        @ExceptionHandler(Exception.class)
        public ResponseEntity<String> handleException(Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500).body("❌ 서버 오류: " + e.getMessage());
        }
    }

    /**
     * ✅ 다중 파일 업로드 처리
     */
    @PostMapping("/fileupload.do")
    public ResponseEntity<String> uploadFile(
        @RequestParam("file") MultipartFile[] files,
        @RequestParam String hospCd,
        @RequestParam String fileGb,
        @RequestParam String notiSeq,
        @RequestParam String regUser,
        @RequestParam String regIp
    ) {
        try {
            System.out.println("파일 수: " + files.length);

            for (MultipartFile file : files) {
                if (file.isEmpty()) continue;

                String originalFilename = file.getOriginalFilename();
                System.out.println("파일명: " + originalFilename);

                String fileName = UUID.randomUUID() + "_" + originalFilename;
                java.io.File tempFile = Files.createTempFile("upload_", fileName).toFile();
                file.transferTo(tempFile);

                String folder = hospCd + "/" + notiSeq + "/" + fileGb;

                long fileSizeInKB = file.getSize();
                String fileSize = Long.toString(fileSizeInKB / 1024);

                System.out.println("파일사이즈: " + fileSize);
                boolean result = false;
                try {
                    result = sftpService.uploadFile(
                        tempFile.getAbsolutePath(), originalFilename, folder,
                        hospCd, fileGb, notiSeq, regUser, regIp, fileSize);
                } finally {
                    // 임시파일 삭제
                    if (tempFile.exists()) {
                        tempFile.delete();
                    }
                }

                if (!result) {
                    return ResponseEntity.status(500).body("❌ 일부 업로드 실패");
                }
            }

            return ResponseEntity.ok("✅ 모든 파일 업로드 성공");

        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500).body("❌ 업로드 실패: " + e.getMessage());
        }
    }

    @PostMapping("/deleteFile.do")
    public ResponseEntity<String> deleteFile(@RequestParam String hospCd,
                                             @RequestParam String filePath,
                                             @RequestParam String fileSeq,
                                             @RequestParam String fileGb,
                                             @RequestParam String updUser,
                                             @RequestParam String updIp) {
        boolean result = sftpService.deleteFile(hospCd, filePath, fileSeq, fileGb, updUser, updIp);

        if (result) {
            return ResponseEntity.ok("✅ 삭제 성공");
        } else {
            return ResponseEntity.status(500).body("❌ 삭제 실패");
        }
    }

    @GetMapping("/download.do")
    public void downloadFile(@RequestParam("filePath") String filePath, HttpServletResponse response) {
        Session session = null;
        ChannelSftp channelSftp = null;

        try {
            JSch jsch = new JSch();
            session = jsch.getSession(SFTP_USER, SFTP_HOST, SFTP_PORT);
            session.setPassword(SFTP_PASSWORD);

            Properties config = new Properties();
            config.put("StrictHostKeyChecking", "no");
            session.setConfig(config);

            session.connect();
            channelSftp = (ChannelSftp) session.openChannel("sftp");
            channelSftp.connect();

            String cleanedPath = filePath;
            if (filePath.startsWith(BASE_DIRECTORY)) {
                cleanedPath = filePath.substring(BASE_DIRECTORY.length());
            }
            String remoteFilePath = BASE_DIRECTORY + cleanedPath;
            
            String fileName = filePath.substring(filePath.lastIndexOf("/") + 1);

            log.error("📁 요청된 파일 경로: " + remoteFilePath);	
            System.out.println("📁 요청된 파일 경로: " + remoteFilePath);
            
            System.out.println("filePath: " + filePath);
            System.out.println("BASE_DIRECTORY: " + BASE_DIRECTORY);
            System.out.println("cleanedPath: " + cleanedPath);
            System.out.println("remoteFilePath: " + remoteFilePath);
            

            // ✅ 경로 존재 여부 확인
            try {
                SftpATTRS attrs = channelSftp.lstat(remoteFilePath);
                System.out.println("✅ 경로 확인 완료 (파일 존재): " + remoteFilePath);
            } catch (SftpException e) {
                System.err.println("❌ 경로 오류 또는 파일이 존재하지 않음: " + remoteFilePath);
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("파일을 찾을 수 없습니다.");
                return;
            }

            // ✅ 응답 헤더 설정
            response.setHeader("Content-Disposition", "attachment; filename=\"" + java.net.URLEncoder.encode(fileName, "UTF-8") + "\"");
            response.setContentType("application/octet-stream");

            try (OutputStream out = response.getOutputStream();
                 InputStream in = channelSftp.get(remoteFilePath)) {

                byte[] buffer = new byte[4096];
                int len;
                while ((len = in.read(buffer)) > 0) {
                    out.write(buffer, 0, len);
                }

                out.flush();
                System.out.println("✅ 파일 다운로드 완료: " + fileName);
            }

        } catch (Exception e) {
            e.printStackTrace();
            try {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("❌ 서버 오류 발생");
            } catch (IOException ignored) {}
        } finally {
            disconnectSftp(session, channelSftp);
        }
    }



    // ✅ 연결 해제 메서드
    private void disconnectSftp(Session session, ChannelSftp channelSftp) {
        try {
            if (channelSftp != null && channelSftp.isConnected()) {
                channelSftp.disconnect();
                System.out.println("🔌 SFTP 채널 해제 완료");
            }
            if (session != null && session.isConnected()) {
                session.disconnect();
                System.out.println("🔌 SFTP 세션 해제 완료");
            }
        } catch (Exception e) {
            System.err.println("⚠️ SFTP 연결 해제 중 오류: " + e.getMessage());
        }
    }
}
