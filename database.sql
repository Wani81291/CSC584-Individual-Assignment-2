/* 
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 * Author:  Nur Syazwani
 * Created: Dec 4, 2026
 */

-- Database name: StudentProfilesDB
-- Username: app | Password: app

CREATE TABLE PROFILE (
    STUDENTID VARCHAR(20) PRIMARY KEY,
    NAME VARCHAR(100) NOT NULL,
    PROGRAMME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(100) NOT NULL,
    HOBBIES VARCHAR(255) NOT NULL,
    INTRODUCTION VARCHAR(500)
)

