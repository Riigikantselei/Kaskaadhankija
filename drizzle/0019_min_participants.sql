-- Min osalejaid: the fewest participants a training is planned for. Information
-- only. A training without its own value takes 20, or its expected count (participant_count) when that is smaller.
ALTER TABLE `trainings` ADD `min_participant_count` integer DEFAULT 20 NOT NULL;--> statement-breakpoint
UPDATE `trainings` SET `min_participant_count` = MIN(20, `participant_count`);
