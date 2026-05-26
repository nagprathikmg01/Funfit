package com.funfit.model;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class ParticipantTest {

    @Test
    public void testParticipantCreation() {
        Participant p = new Participant(1, "John Doe", "1234567890", "john@example.com", 2);
        p.setBatchName("Morning Yoga");

        assertEquals(1, p.getPid());
        assertEquals("John Doe", p.getName());
        assertEquals("1234567890", p.getPhone());
        assertEquals("john@example.com", p.getEmail());
        assertEquals(2, p.getBid());
        assertEquals("Morning Yoga", p.getBatchName());
    }

    @Test
    public void testBatchCreation() {
        Batch b = new Batch(1, "Evening Cardio", "05:00 PM - 06:00 PM");

        assertEquals(1, b.getBid());
        assertEquals("Evening Cardio", b.getName());
        assertEquals("05:00 PM - 06:00 PM", b.getTime());
    }
}
