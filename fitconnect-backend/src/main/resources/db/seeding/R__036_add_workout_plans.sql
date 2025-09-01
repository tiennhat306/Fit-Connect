-- Workout Plans Seeding Data
-- Paste your workout plans INSERT statements here


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (1, 'http://workoutlabs.com/fit/wp-content/uploads/2023/09/newbie-orientationbeat-gymtimidation.webp', 'Newbie Orientation: Beat GymTimidation', 'New to the gym? Make it your second home with this 4-week confidence-boosting crash course.', ARRAY[102, 101], ARRAY[28], 98, 4, 'weeks', 'Gym', ARRAY['Adults', 'Older adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (2, 'http://workoutlabs.com/fit/wp-content/uploads/2023/06/20-stronger-fitter-at-home-dumbbell-burner.webp', '20% Stronger & Fitter: At Home Dumbbell Burner', 'Progression is in session: get 20% stronger and fitter in 8 short weeks with just a set of dumbbells. Let’s go!', ARRAY[102, 105, 101], ARRAY[28, 16], 99, 8, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (3, 'http://workoutlabs.com/fit/wp-content/uploads/2022/11/glute-envy-lowerbody-sculpting-plan.jpg', 'Glute Envy: Lower Body Sculpting Plan', 'A perfect entry into the world of glute crafting, this beginner-intermediate training plan will help sculpt that 🍑 nicely, without neglecting your awesome upper body and core.', ARRAY[103, 102], ARRAY[28, 16], 98, 8, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (4, 'http://workoutlabs.com/fit/wp-content/uploads/2022/02/limit-fat-burn-training-plan-workoutlabs.jpg', 'HIIT the Limit: Gym Fat-Burn Plan', 'Ready to challenge yourself in ways you''ve never experienced before? Take on HIIT the Limit – a new kind of fat-burning gym plan!', ARRAY[102, 101], ARRAY[28], 100, 8, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (5, 'http://workoutlabs.com/fit/wp-content/uploads/2020/10/bands-bottles-full-body-crafting-plan.jpg', 'Bands & Bottles: Full Body Crafting Plan', 'Time to dust off those resistance bands & grab a couple of water bottles (or dumbbells if you’ve got them). Your muscles are ready to arrive and your body fat is ready to leave.', ARRAY[102, 104, 101], ARRAY[28, 64], 98, 8, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (6, 'http://workoutlabs.com/fit/wp-content/uploads/2019/11/post-binge-guilt-eraser-workout-pack.jpg', 'Post-Binge Guilt Eraser Workout Pack', 'No need for all that ''guilt'' nonsense that comes with every bite of a celebratory meal. Take on this workout pack; and leave any festive negativity in the wind.', ARRAY[103, 102, 101], ARRAY[28], 99, 3, 'workouts', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (7, 'http://workoutlabs.com/fit/wp-content/uploads/2019/08/the-reset-button.jpg', 'The Get Back on Track Workout', 'The Get Back on Track – also known as ‘Getting a second chance at having a successful workout week’ – is great if you missed your Monday workout.', ARRAY[102, 105, 101], ARRAY[28], 98, 30, 'minutes', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (8, 'http://workoutlabs.com/fit/wp-content/uploads/2019/08/no-equipment-workout-variety-pack.jpg', 'No-Equipment Workout Variety Pack', 'Not quite ready to commit to a full workout plan? No worries, we’ve got you more than covered!', ARRAY[102, 105, 101], ARRAY[28, 13], 98, 3, 'workouts', 'Home based', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (9, 'http://workoutlabs.com/fit/wp-content/uploads/2019/08/total-body-toning-2-gym-workout-plan.jpg', 'Total Body Tone 2: Advanced Gym Plan', 'Are you ready to continue carving away at that Greek God-like statue of a physique? This advanced plan will give you all the tools you need. Get sculpting!', ARRAY[103, 102, 101], ARRAY[28], 100, 8, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (10, 'http://workoutlabs.com/fit/wp-content/uploads/2019/08/home-advantage-no-equipment-plan.jpg', 'Home Run: Advanced No-Equipment Plan', 'Push the intensity levels up a notch without the costly gym membership with this advanced training plan. Crank up your home stereo and prepare for battle!', ARRAY[102, 105, 104, 101], ARRAY[28, 13], 100, 8, 'weeks', 'Home based', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (11, 'http://workoutlabs.com/fit/wp-content/uploads/2018/04/summer-maintenance-12-workout-mix1.jpg', 'Summer Maintenance: 12-Workout Mix', 'When summer arrives and everyone else is slacking off, you can show them who’s boss with this awesome mix of workouts.', ARRAY[102, 105, 101], ARRAY[28, 13], 98, 4, 'weeks', 'Home based', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (12, 'http://workoutlabs.com/fit/wp-content/uploads/2017/11/home-power-intermediate-weight-loss-toning-plan.jpg', 'Home Power: No-Equipment Fat Loss & Toning Plan', 'Ready to advance things a little more in the casa? All you need is some space and a tough mindset. This plan will help you do the rest.', ARRAY[102, 101], ARRAY[28, 13], 99, 6, 'weeks', 'Home based', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (13, 'http://workoutlabs.com/fit/wp-content/uploads/2017/10/vive-la-resistance-resistance-band-workout-plan.jpg', 'Vive la Resistance! Resistance Band Workout Plan', 'When gym is just not good enough for you and resistance bands are your jam – Vive la Resistance!', ARRAY[102, 101], ARRAY[28, 64], 99, 6, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (14, 'http://workoutlabs.com/fit/wp-content/uploads/2017/08/strength-power-endurance-cyclist-workout-pack.jpg', 'Road Warrior: Ultimate Cyclist Workout Pack', 'Time to up your cycling game but in a way that doesn’t involve sitting on the saddle for 6 hours.', ARRAY[103, 105, 101], ARRAY[28], 99, 3, 'workouts', 'Gym', ARRAY['Adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (15, 'http://workoutlabs.com/fit/wp-content/uploads/2017/07/pure-power-advanced-strength-training-plan.jpg', 'Pure Power: Strength and Toning Training Plan', 'When intermediate plans begin to feel too easy, you’re ready for something new. It''s time to sweat the way you should and ache the way you secretly want to.', ARRAY[103, 102], ARRAY[28], 99, 6, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (16, 'http://workoutlabs.com/fit/wp-content/uploads/2017/06/baby-got-back-back-butt-resistance-band-workout-pack3.jpg', 'Baby Got Back: Back & Butt 3-Day Workout Pack', 'When people hate to see you go, but love to watch you leave – give them something to look at.', ARRAY[103, 102], ARRAY[28, 64], 99, 3, 'workouts', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (17, 'http://workoutlabs.com/fit/wp-content/uploads/2017/06/grand-slam-tennis-workout-pack1.jpg', 'The Grand Slam: 3-Day Tennis Workout Pack', 'Fancy clearing up more matches in straight sets? Smash your way through this 3-day workout pack to boost your game on and off the court.', ARRAY[102, 105, 104], ARRAY[28], 99, 3, 'workouts', 'Gym', ARRAY['Adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (18, 'http://workoutlabs.com/fit/wp-content/uploads/2017/05/engage-intermediate-full-body-crafting-plan.jpg', 'Engage: Intermediate Full Body Crafting Plan', 'If you’ve completed the Beginner Transformation Plan or if you’re ready for something a little more challenging, this plan is for you.', ARRAY[102, 101], ARRAY[28], 99, 6, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (19, 'http://workoutlabs.com/fit/wp-content/uploads/2017/05/postnatal-power-post-pregnancy-workout-pack2.jpg', 'Postnatal Power: Post-Pregnancy Workout Pack', 'Spend some time taking care of your heart, body and mind with this 3-workout pack that will help restore your body after giving birth.', ARRAY[102, 101], ARRAY[28, 41], 98, 3, 'workouts', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (20, 'http://workoutlabs.com/fit/wp-content/uploads/2017/04/intro-to-weightlifting-6-week-beginner-plan1.jpg', 'Intro to Weightlifting: Gym Novice Plan', 'Just joined the gym and want a proper and safe introduction to weightlifting? This 6-week plan is designed for you.', ARRAY[103, 101], ARRAY[28], 98, 6, 'weeks', 'Gym', ARRAY['Adults', 'Older adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (21, 'http://workoutlabs.com/fit/wp-content/uploads/2017/04/peak-zone-3-day-full-body-workout-pack.jpg', 'Peak Zone: 3-Day Full Body Workout Pack', 'This 3-routine pack contains a week of gym workouts to hit every muscle group in your body. Get ready to push your body to the limit and grow leaner, stronger and faster.', ARRAY[102, 105, 101], ARRAY[28], 99, 3, 'workouts', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (22, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/energize-awaken-beginner-yoga-sequence.jpg', 'Energize & Awaken Yoga Sequence', 'Perfect for sluggish mornings or anytime you need an energy boost, this sequence invigorates both mind and body.', ARRAY[104], ARRAY[28, 13], 98, 9, 'minutes', 'Yoga', ARRAY['Adults', 'Older adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (23, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/destress-refresh-yoga-sequence.jpg', 'Destress & Refresh Yoga Sequence', 'Bring mind and body back to their natural state of calm with major stress-relieving poses to center and ground your energy.', ARRAY[104], ARRAY[28, 13], 98, 9, 'minutes', 'Yoga', ARRAY['Adults', 'Older adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (24, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/dynamic-warm-up-yoga-sequence.jpg', 'Dynamic Warm-Up Yoga Sequence', 'Warm up your entire body and get into a yoga mindset with this essential warm-up sequence.', ARRAY[104], ARRAY[28, 13], 98, 6, 'minutes', 'Yoga', ARRAY['Adults', 'Older adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (25, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/kettle-to-the-metal-fat-loss-kettlebell-workout.jpg', 'Kettle to the Metal: Fat Loss Kettlebell Workout', 'Tired of using the same old dumbbells like every other chump? Try something new with this high-intensity kettlebell workout; be the new trend setter of the gym.', ARRAY[101], ARRAY[28, 42], 99, 37, 'minutes', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (26, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/dirty-dozen-15-min-crossfit-challenge.jpg', 'The Dirty Dozen: 15-min Crossfit Challenge', 'CrossFit is huge, and you can be too when you try more workouts like this. Our 15-minute challenge will have you sweatin’ buckets & stackin'' slabs in no time.', ARRAY[103, 105, 101], ARRAY[28], 100, 10, 'minutes', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (27, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/bodyweight-buff-no-equipment-muscle-builder-workout.jpg', 'Bodyweight Buff: No-Equipment Muscle Builder', 'There are those who say it’s impossible to get buff by only using bodyweight workouts; and then there’s you. Show them how wrong they are.', ARRAY[103], ARRAY[28, 13], 100, 17, 'minutes', 'Home based', ARRAY['Adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (28, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/max-trx-suspension-training-circuit-workout1.jpg', 'Max TRX: Suspension Training Circuit', 'Take out those bands, suspend them to a wall or beam, and sweat like crazy with this full-body TRX fat burner. You’re going to need a hug after this one.', ARRAY[103, 102, 101], ARRAY[28, 45], 99, 49, 'minutes', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (29, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/full-body-pre-workout-dynamic-warm-ups.jpg', 'Full Body Pre-Workout Dynamic Warm Ups', 'Get that entire temple of a body ready for action with this dynamic, muscle-activating warm up.', ARRAY[104], ARRAY[28, 13], 98, 12, 'minutes', 'Gym', ARRAY['Adults', 'Older adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (30, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/post-workout-cooldown-stretching-routine.jpg', 'Post-workout Full Body Cooldown Stretches', 'Time to sit back and reflect on the intense workout that has just passed in a flash. Stretch out those weary muscles, they deserve all your love.', ARRAY[104], ARRAY[28, 13], 98, 12, 'minutes', 'Gym', ARRAY['Adults', 'Older adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (31, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/pure-abs-attack-and-booty-blast-gym-workout.jpg', 'Pure Abs Attack & Booty Blast Gym Workout', '"I''m not a fan of firm abs and a squat booty" - Said no one, ever. Which is why we’re going to focus on those two wonderful features of the human form.', ARRAY[103, 102], ARRAY[28], 99, 60, 'minutes', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (32, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/golden-workout-seniors-strength-mobility-older-adults.jpg', 'The Golden Workout: Seniors’ Strength & Mobility', 'Maintaining a strong and limber body with age is an investment for the present and future. The Golden Workout is here, consider it your tip off, and use it wisely.', ARRAY[102, 104], ARRAY[28, 13], 98, 46, 'minutes', 'Home based', ARRAY['Older adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (33, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/ultimate-upper-body-crafting-gym-circuit.jpg', 'Ultimate Upper-Body Crafting Gym Circuit', 'It’s time to craft that upper body into a weapon. All you need is the right crafting tool… this workout is that tool.', ARRAY[103], ARRAY[28], 99, 36, 'minutes', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (34, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/bingo-wing-bye-bye-arm-toning-workout.jpg', 'Bingo Wing Bye-Bye: Arm Toning Workout', 'With this workout you can say bye-bye to those bingo wings that always seem to just...hang around. A set of dumbbells is all you need.', ARRAY[102, 101], ARRAY[28, 16], 98, 35, 'minutes', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (35, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/total-body-toning-gym-workout-plan.jpg', 'Total Body Tone: Gym Workout Plan', 'The title doesn’t leave much mystery but the plan itself does. The Total Body Toning plan’s magic will reveal your fantastic body hiding beneath that soft layer covering it – in only 8 weeks.', ARRAY[102, 101], ARRAY[28], 99, 8, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (36, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/incredible-bulk-muscle-gainer-workout-plan1.jpg', 'The Incredible Bulk: Muscle Gainer', '8 weeks to have you looking like a gladiator’s statue carved out of marble by the Greek God Zeus himself! Challenge accepted!', ARRAY[103, 101], ARRAY[28], 99, 8, 'weeks', 'Gym', ARRAY['Adults', 'Teens'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (37, 'http://workoutlabs.com/fit/wp-content/uploads/2017/03/habitat-at-home-no-equipment-plan21.jpg', 'Home Advantage: Ultimate No-Equipment Plan', 'Who needs a gym when you’re perfectly able to whip that body into shape in the comfort of your own home? No need for gym clothes, just begin!', ARRAY[102, 104, 101], ARRAY[28, 13], 98, 8, 'weeks', 'Home based', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (38, 'http://workoutlabs.com/fit/wp-content/uploads/2017/02/four-week-intensive-slim-down-gym-training-plan.jpg', 'Four Week Intensive Slim Down', 'This 5-workouts-per-week gym training plan for women and men will get you in tip-top shape pronto. Ready to sweat? Let’s go!', ARRAY[102, 101], ARRAY[28], 99, 4, 'weeks', 'Gym', ARRAY['Adults'], CURRENT_TIMESTAMP);


INSERT INTO workout_plan (plan_id, cover_img_url, name, description, goal_list, equip_list, difficulty, duration, duration_unit, type, age_group_list, created_at)
VALUES (39, 'http://workoutlabs.com/fit/wp-content/uploads/2017/02/beginner-full-body-transformation-gym-training-plan.jpg', 'Beginner Full Body Transformation', 'Great for starting your fitness journey, this beginner training plan will leave pounds of body fat crying in a pool on the ground. It will be emotional.', ARRAY[102, 101], ARRAY[28], 98, 6, 'weeks', 'Gym', ARRAY['Adults', 'Older adults', 'Teens'], CURRENT_TIMESTAMP);


--Reset sequence
SELECT setval('workout_plan_plan_id_seq', (SELECT MAX(plan_id) FROM workout_plan));