package com.hajara.academy.portal;
import java.util.*;
import java.time.Instant;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.transaction.support.TransactionTemplate;
@RestController
@RequestMapping("/api/portal/admin/students")
public class ManualEnrollmentController {
 private final BatchService batches; private final DemoEnrollmentService enrollment; private final PasswordEncoder encoder; private final StudentMail mail; private final JdbcTemplate jdbc; private final TransactionTemplate tx;
 public ManualEnrollmentController(BatchService batches,DemoEnrollmentService enrollment,PasswordEncoder encoder,StudentMail mail,JdbcTemplate jdbc,TransactionTemplate tx){this.batches=batches;this.enrollment=enrollment;this.encoder=encoder;this.mail=mail;this.jdbc=jdbc;this.tx=tx;}
 @PostMapping("/manual") public Map<String,Object> add(@RequestParam Long batchId,@Valid @RequestBody PortalDtos.Register r){
  String email=r.email().trim().toLowerCase(Locale.ROOT);String issue=com.hajara.academy.security.PasswordPolicy.violation(r.password(),email);
  if(issue!=null)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,issue);
  var result=tx.execute(status->{jdbc.queryForList("SELECT id FROM academy_batches WHERE id=? FOR UPDATE",batchId);var batch=batches.requireManualBatch(batchId);boolean test=BatchService.isTest(batch);String ref=UUID.randomUUID().toString();
   var pending=new DemoEnrollmentController.Pending(r.name().trim(),r.age(),email,StudentPhone.normalize(r.phone()),encoder.encode(r.password()),batchId,Instant.now(),ref);
   return enrollment.completePaid(pending,((Number)batch.get("course_id")).longValue(),test?java.math.BigDecimal.ZERO:new java.math.BigDecimal(batch.get("course_fee").toString()),test?"DEMO":"MANUAL","MANUAL-"+ref);
  });
  var out=new HashMap<String,Object>(result);out.put("welcomeEmailSent",mail.welcome(email,r.name(),String.valueOf(result.get("studentId"))));return out;
 }
}
