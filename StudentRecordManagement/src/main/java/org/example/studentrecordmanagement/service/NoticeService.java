package org.example.studentrecordmanagement.service;

import org.example.studentrecordmanagement.model.Notice;
import org.example.studentrecordmanagement.repository.NoticeRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class NoticeService {

    private final NoticeRepository noticeRepository;

    public NoticeService(NoticeRepository noticeRepository) {
        this.noticeRepository = noticeRepository;
    }

    public List<Notice> getAllNotices() {
        return noticeRepository.findAllByOrderByPublishDateDesc();
    }

    public Notice saveNotice(Notice notice) {
        return noticeRepository.save(notice);
    }
    
    public void deleteNotice(Long id) {
        noticeRepository.deleteById(id);
    }
}
