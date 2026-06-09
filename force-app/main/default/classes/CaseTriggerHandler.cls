/**
 * Handles automation that runs when a Case is created.
 * Sets sensible defaults so new Cases are consistent and routable.
 */
public with sharing class CaseTriggerHandler {

    @TestVisible
    private static final String DEFAULT_PRIORITY = 'Medium';
    @TestVisible
    private static final String DEFAULT_ORIGIN = 'Web';

    /**
     * Runs before new Cases are inserted.
     * @param newCases the Cases about to be created
     */
    public static void onBeforeInsert(List<Case> newCases) {
        if (newCases == null || newCases.isEmpty()) {
            return;
        }

        for (Case c : newCases) {
            // Default the priority when the source didn't set one.
            if (String.isBlank(c.Priority)) {
                c.Priority = DEFAULT_PRIORITY;
            }

            // Default the channel the Case came in through.
            if (String.isBlank(c.Origin)) {
                c.Origin = DEFAULT_ORIGIN;
            }
        }
    }
}
