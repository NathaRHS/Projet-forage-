package com.example.app.constants;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public final class StatutIds {

    public static final long DEMANDE_CREEE = 1L;
    public static final long DEVIS_ETUDE_ACCEPTE = 2L;
    public static final long DEVIS_ETUDE_REFUSE = 3L;
    public static final long DEVIS_FORAGE_CREE = 4L;
    public static final long DEVIS_FORAGE_ACCEPTE = 5L;
    public static final long DEVIS_FORAGE_REFUSE = 6L;

    private static final Set<Long> FIXED_IDS = new HashSet<>(Arrays.asList(
            DEMANDE_CREEE,
            DEVIS_ETUDE_ACCEPTE,
            DEVIS_ETUDE_REFUSE,
            DEVIS_FORAGE_CREE,
            DEVIS_FORAGE_ACCEPTE,
            DEVIS_FORAGE_REFUSE
    ));

    private StatutIds() {
    }

    public static boolean isFixed(Long id) {
        return id != null && FIXED_IDS.contains(id);
    }
}
