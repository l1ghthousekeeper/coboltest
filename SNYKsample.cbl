       IDENTIFICATION DIVISION.                                            
       PROGRAM-ID. SNYK-DEMO.                                              
       ENVIRONMENT DIVISION.                                               
       DATA DIVISION.                                                      
       WORKING-STORAGE SECTION.                                            
      * Hardcoded cryptographic key (CWE-321)                              
       01  HARDCODED-KEY        PIC X(16) VALUE "ABC123ABC123ABCD".        
      * Hardcoded IV (CWE-329)                                             
       01  INIT-VECTOR          PIC X(08) VALUE "12345678".                
      * Use of broken crypto (CWE-327)                                     
       01  ENCRYPT-METHOD       PIC X(10) VALUE "DES".                     
      * Password in comment (CWE-798)                                      
      * The database password is supersecret123                            
      * Hardcoded credentials (CWE-798)                                    
       01  DB-USER              PIC X(20) VALUE "ADMIN".                   
       01  DB-PASS              PIC X(20) VALUE "supersecret123".          
      * Cleartext sensitive info (CWE-319)                                 
       01  CLEAR-TEXT-DATA   PIC X(50) VALUE "Sensitive customer info".    
      * Potential injection via ACCEPT (CWE-74)                            
       01  USER-INPUT           PIC X(50).                                 
      * Debug feature enabled (CWE-497)                                    
       01  DEBUG-FLAG           PIC X    VALUE "Y".                        
      * Missing SQLCA (CWE-388)                                            
      * EXEC SQL INCLUDE SQLCA END-EXEC.   <--- INTENTIONALLY MISSING      
      * Ignored error condition (CWE-388)                                  
       01  STATUS-CODE          PIC 9(04) VALUE 0000.                      
       PROCEDURE DIVISION.                                                 
       MAIN-ROUTINE.                                                       
      * Information leakage - ACCEPT FROM CONSOLE (CWE-200)                
           ACCEPT USER-INPUT FROM CONSOLE.                                 
      * Displaying sensitive info (CWE-200)                                
           DISPLAY "User entered: " USER-INPUT.                            
           DISPLAY "Sensitive Data: " CLEAR-TEXT-DATA.                     
      * Inadequate encryption strength + risky algorithm (CWE-326/327)     
           DISPLAY "Encrypting using DES with key " HARDCODED-KEY.         
      * Dynamic SQL - vulnerable to injection (CWE-89, CWE-359)            
           EXEC SQL                                                        
                INSERT INTO CUSTOMERS (NAME)                               
                VALUES (:USER-INPUT)                                       
           END-EXEC.                                                       
      * Debug leakage (CWE-497)                                            
           IF DEBUG-FLAG = "Y"                                             
               DISPLAY "DUMPING DEBUG INFO..."                             
               DISPLAY "HARDCODED KEY IS: " HARDCODED-KEY          
           END-IF.                                                 
      * Multiple HANDLE ABEND declarations (CWE-388)               
           HANDLE ABEND.                                           
           HANDLE ABEND.                                           
      * Unchecked error code (CWE-388)                             
           IF STATUS-CODE = 0000                                   
              CONTINUE   *> ignoring error                         
           END-IF.                                                 
      * DUMPCODE leakage (CWE-215)                                 
           CALL "DUMPCODE".                                        
           STOP RUN.                                               