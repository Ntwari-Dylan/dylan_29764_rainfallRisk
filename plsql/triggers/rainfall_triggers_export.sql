SQL> SELECT TEXT
  2  FROM USER_SOURCE
  3  WHERE TYPE = 'TRIGGER'
  4  AND NAME IN (
  5      'TRG_ADMIN_AREA_RESTRICT',
  6      'TRG_ADMIN_AREA_AUDIT',
  7      'TRG_METADATA_RESTRICT',
  8      'TRG_METADATA_AUDIT',
  9      'TRG_PERIOD_RESTRICT',
 10      'TRG_PERIOD_AUDIT',
 11      'TRG_STAGING_RESTRICT',
 12      'TRG_STAGING_AUDIT',
 13      'TRG_OBSERVATION_COMPOUND'
 14  )
 15  ORDER BY NAME, LINE;

TEXT                                                                            
--------------------------------------------------------------------------------
TRIGGER trg_admin_area_audit                                                    
AFTER INSERT OR UPDATE OR DELETE ON ADMINISTRATIVE_AREA                         
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           
    IF INSERTING THEN                                                           
        v_operation := 'INSERT';                                                
    ELSIF UPDATING THEN                                                         
        v_operation := 'UPDATE';                                                
    ELSE                                                                        
        v_operation := 'DELETE';                                                

TEXT                                                                            
--------------------------------------------------------------------------------
    END IF;                                                                     
                                                                                
    pr_log_rainfall_audit(                                                      
        'ADMINISTRATIVE_AREA',                                                  
        v_operation,                                                            
        'ALLOWED',                                                              
        'Operation completed successfully.'                                     
    );                                                                          
END;                                                                            
TRIGGER trg_admin_area_restrict                                                 
BEFORE INSERT OR UPDATE OR DELETE ON ADMINISTRATIVE_AREA                        

TEXT                                                                            
--------------------------------------------------------------------------------
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           
    IF INSERTING THEN                                                           
        v_operation := 'INSERT';                                                
    ELSIF UPDATING THEN                                                         
        v_operation := 'UPDATE';                                                
    ELSE                                                                        
        v_operation := 'DELETE';                                                
    END IF;                                                                     
                                                                                

TEXT                                                                            
--------------------------------------------------------------------------------
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN                          
        pr_log_rainfall_audit(                                                  
            'ADMINISTRATIVE_AREA',                                              
            v_operation,                                                        
            'DENIED',                                                           
            'Operation blocked on a weekday or public holiday.'                 
        );                                                                      
                                                                                
        RAISE_APPLICATION_ERROR(                                                
            -20001,                                                             
            'Operation denied: employees cannot modify data on weekdays or publi

TEXT                                                                            
--------------------------------------------------------------------------------
c holidays.'                                                                    
                                                                                
        );                                                                      
    END IF;                                                                     
END;                                                                            
TRIGGER trg_metadata_audit                                                      
AFTER INSERT OR UPDATE OR DELETE ON DATASET_METADATA                            
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           
    IF INSERTING THEN                                                           

TEXT                                                                            
--------------------------------------------------------------------------------
        v_operation := 'INSERT';                                                
    ELSIF UPDATING THEN                                                         
        v_operation := 'UPDATE';                                                
    ELSE                                                                        
        v_operation := 'DELETE';                                                
    END IF;                                                                     
                                                                                
    pr_log_rainfall_audit(                                                      
        'DATASET_METADATA',                                                     
        v_operation,                                                            
        'ALLOWED',                                                              

TEXT                                                                            
--------------------------------------------------------------------------------
        'Operation completed successfully.'                                     
    );                                                                          
END;                                                                            
TRIGGER trg_metadata_restrict                                                   
BEFORE INSERT OR UPDATE OR DELETE ON DATASET_METADATA                           
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           
    IF INSERTING THEN                                                           
        v_operation := 'INSERT';                                                
    ELSIF UPDATING THEN                                                         

TEXT                                                                            
--------------------------------------------------------------------------------
        v_operation := 'UPDATE';                                                
    ELSE                                                                        
        v_operation := 'DELETE';                                                
    END IF;                                                                     
                                                                                
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN                          
        pr_log_rainfall_audit(                                                  
            'DATASET_METADATA',                                                 
            v_operation,                                                        
            'DENIED',                                                           
            'Operation blocked on a weekday or public holiday.'                 

TEXT                                                                            
--------------------------------------------------------------------------------
        );                                                                      
                                                                                
        RAISE_APPLICATION_ERROR(                                                
            -20002,                                                             
            'Operation denied: weekdays and public holidays are restricted.'    
        );                                                                      
    END IF;                                                                     
END;                                                                            
TRIGGER trg_observation_compound                                                
FOR INSERT OR UPDATE OR DELETE ON RAINFALL_OBSERVATION                          
COMPOUND TRIGGER                                                                

TEXT                                                                            
--------------------------------------------------------------------------------
                                                                                
    v_operation VARCHAR2(10);                                                   
    v_row_count NUMBER := 0;                                                    
                                                                                
    BEFORE STATEMENT IS                                                         
    BEGIN                                                                       
        IF INSERTING THEN                                                       
            v_operation := 'INSERT';                                            
        ELSIF UPDATING THEN                                                     
            v_operation := 'UPDATE';                                            
        ELSE                                                                    

TEXT                                                                            
--------------------------------------------------------------------------------
            v_operation := 'DELETE';                                            
        END IF;                                                                 
                                                                                
        IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN                      
            pr_log_rainfall_audit(                                              
                'RAINFALL_OBSERVATION',                                         
                v_operation,                                                    
                'DENIED',                                                       
                'Operation blocked on a weekday or public holiday.'             
            );                                                                  
                                                                                

TEXT                                                                            
--------------------------------------------------------------------------------
            RAISE_APPLICATION_ERROR(                                            
                -20005,                                                         
                'Operation denied: weekdays and public holidays are restricted.'
                                                                                
                                                                                
            );                                                                  
        END IF;                                                                 
    END BEFORE STATEMENT;                                                       
                                                                                
    AFTER EACH ROW IS                                                           
    BEGIN                                                                       

TEXT                                                                            
--------------------------------------------------------------------------------
        v_row_count := v_row_count + 1;                                         
    END AFTER EACH ROW;                                                         
                                                                                
    AFTER STATEMENT IS                                                          
    BEGIN                                                                       
        pr_log_rainfall_audit(                                                  
            'RAINFALL_OBSERVATION',                                             
            v_operation,                                                        
            'ALLOWED',                                                          
            'Successfully processed rows: ' || v_row_count                      
        );                                                                      

TEXT                                                                            
--------------------------------------------------------------------------------
    END AFTER STATEMENT;                                                        
                                                                                
END trg_observation_compound;                                                   
TRIGGER trg_period_audit                                                        
AFTER INSERT OR UPDATE OR DELETE ON RAINFALL_PERIOD                             
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           
    IF INSERTING THEN                                                           
        v_operation := 'INSERT';                                                
    ELSIF UPDATING THEN                                                         

TEXT                                                                            
--------------------------------------------------------------------------------
        v_operation := 'UPDATE';                                                
    ELSE                                                                        
        v_operation := 'DELETE';                                                
    END IF;                                                                     
                                                                                
    pr_log_rainfall_audit(                                                      
        'RAINFALL_PERIOD',                                                      
        v_operation,                                                            
        'ALLOWED',                                                              
        'Operation completed successfully.'                                     
    );                                                                          

TEXT                                                                            
--------------------------------------------------------------------------------
END;                                                                            
TRIGGER trg_period_restrict                                                     
BEFORE INSERT OR UPDATE OR DELETE ON RAINFALL_PERIOD                            
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           
    IF INSERTING THEN                                                           
        v_operation := 'INSERT';                                                
    ELSIF UPDATING THEN                                                         
        v_operation := 'UPDATE';                                                
    ELSE                                                                        

TEXT                                                                            
--------------------------------------------------------------------------------
        v_operation := 'DELETE';                                                
    END IF;                                                                     
                                                                                
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN                          
        pr_log_rainfall_audit(                                                  
            'RAINFALL_PERIOD',                                                  
            v_operation,                                                        
            'DENIED',                                                           
            'Operation blocked on a weekday or public holiday.'                 
        );                                                                      
                                                                                

TEXT                                                                            
--------------------------------------------------------------------------------
        RAISE_APPLICATION_ERROR(                                                
            -20003,                                                             
            'Operation denied: weekdays and public holidays are restricted.'    
        );                                                                      
    END IF;                                                                     
END;                                                                            
TRIGGER trg_staging_audit                                                       
AFTER INSERT OR UPDATE OR DELETE ON RAINFALL_STAGING                            
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           

TEXT                                                                            
--------------------------------------------------------------------------------
    IF INSERTING THEN                                                           
        v_operation := 'INSERT';                                                
    ELSIF UPDATING THEN                                                         
        v_operation := 'UPDATE';                                                
    ELSE                                                                        
        v_operation := 'DELETE';                                                
    END IF;                                                                     
                                                                                
    pr_log_rainfall_audit(                                                      
        'RAINFALL_STAGING',                                                     
        v_operation,                                                            

TEXT                                                                            
--------------------------------------------------------------------------------
        'ALLOWED',                                                              
        'Operation completed successfully.'                                     
    );                                                                          
END;                                                                            
TRIGGER trg_staging_restrict                                                    
BEFORE INSERT OR UPDATE OR DELETE ON RAINFALL_STAGING                           
DECLARE                                                                         
    v_operation VARCHAR2(10);                                                   
BEGIN                                                                           
    IF INSERTING THEN                                                           
        v_operation := 'INSERT';                                                

TEXT                                                                            
--------------------------------------------------------------------------------
    ELSIF UPDATING THEN                                                         
        v_operation := 'UPDATE';                                                
    ELSE                                                                        
        v_operation := 'DELETE';                                                
    END IF;                                                                     
                                                                                
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'Y' THEN                          
        pr_log_rainfall_audit(                                                  
            'RAINFALL_STAGING',                                                 
            v_operation,                                                        
            'DENIED',                                                           

TEXT                                                                            
--------------------------------------------------------------------------------
            'Operation blocked on a weekday or public holiday.'                 
        );                                                                      
                                                                                
        RAISE_APPLICATION_ERROR(                                                
            -20004,                                                             
            'Operation denied: weekdays and public holidays are restricted.'    
        );                                                                      
    END IF;                                                                     
END;                                                                            

236 rows selected.

SQL> SPOOL OFF;
