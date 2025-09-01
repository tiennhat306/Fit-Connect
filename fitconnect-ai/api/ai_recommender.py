import pandas as pd
import numpy as np
import pickle
import os
import time
from datetime import datetime
from sklearn.ensemble import RandomForestRegressor
from sklearn.preprocessing import MultiLabelBinarizer, LabelEncoder
from sklearn.metrics.pairwise import cosine_similarity
from sklearn.feature_extraction.text import TfidfVectorizer
import psycopg2
from django.conf import settings
import logging

logger = logging.getLogger(__name__)

class WorkoutRecommender:
    def __init__(self):
        self.model = None
        self.data = None
        self.last_reload = 0
        self.type_map = {
            1: "Gym",
            2: "Home based", 
            3: "Yoga"
        }
        
        self.goal_map = {
            133: "Cardiovascular health",
            103: "Gain muscle",
            102: "Get toned", 
            105: "Increase endurance",
            104: "Increase flexibility",
            134: "Improve function",
            101: "Lose fat"
        }
        
        self.equip_map = {
            28: "Full gym",
            13: "NO EQUIPMENT",
            16: "Dumbbells",
            42: "Kettlebells", 
            47: "Medicine Ball",
            64: "Resistance Bands",
            45: "Suspension Straps / TRX",
            41: "Swiss / Exercise Ball"
        }
        
        self.difficulty_map = {
            98: "Beginner",
            99: "Intermediate", 
            100: "Advanced"
        }
        
        self.age_group_map = {
            1: "Teens",
            2: "Adults",
            3: "Older adults"
        }
        
        self._load_or_create_model()
    
    def _load_data_from_postgres(self):
        """Load workout plan data from PostgreSQL database"""
        try:
            conn = psycopg2.connect(
                host=settings.POSTGRES_CONFIG['host'],
                port=settings.POSTGRES_CONFIG['port'],
                database=settings.POSTGRES_CONFIG['database'],
                user=settings.POSTGRES_CONFIG['user'],
                password=settings.POSTGRES_CONFIG['password']
            )
            
            query = """
            SELECT 
                plan_id,
                cover_img_url,
                name,
                description,
                goal_list,
                equip_list,
                difficulty,
                duration,
                duration_unit,
                type,
                age_group_list,
                created_at
            FROM workout_plan
            """
            
            df = pd.read_sql_query(query, conn)
            conn.close()
            
            logger.info(f"Loaded {len(df)} workout plans from database")
            return df
            
        except Exception as e:
            logger.error(f"Error loading data from PostgreSQL: {e}")
            # Fallback to sample data if database is not available
            return self._create_sample_data()
    
    def _create_sample_data(self):
        """Create sample data for testing when database is not available"""
        sample_data = [
            {
                'plan_id': 1,
                'cover_img_url': 'http://workoutlabs.com/fit/wp-content/uploads/2023/09/newbie-orientationbeat-gymtimidation.webp',
                'name': 'Newbie Orientation: Beat GymTimidation',
                'description': 'New to the gym? Make it your second home with this 4-week confidence-boosting crash course.',
                'goal_list': [102, 101],
                'equip_list': [28],
                'difficulty': 98,
                'duration': 4,
                'duration_unit': 'weeks',
                'type': 'Gym',
                'age_group_list': ['Adults', 'Older adults'],
                'created_at': '2025-06-19 07:29:50.109207'
            },
            {
                'plan_id': 2,
                'cover_img_url': 'http://workoutlabs.com/fit/wp-content/uploads/2023/06/20-stronger-fitter-at-home-dumbbell-burner.webp',
                'name': '20% Stronger & Fitter: At Home Dumbbell Burner',
                'description': 'Progression is in session: get 20% stronger and fitter in 8 short weeks with just a set of dumbbells. Let\'s go!',
                'goal_list': [102, 105, 101],
                'equip_list': [28, 16],
                'difficulty': 99,
                'duration': 8,
                'duration_unit': 'weeks',
                'type': 'Gym',
                'age_group_list': ['Adults'],
                'created_at': '2025-06-19 07:29:50.109207'
            },
            {
                'plan_id': 3,
                'cover_img_url': 'http://workoutlabs.com/fit/wp-content/uploads/2022/11/glute-envy-lowerbody-sculpting-plan.jpg',
                'name': 'Glute Envy: Lower Body Sculpting Plan',
                'description': 'A perfect entry into the world of glute crafting, this beginner-intermediate training plan will help sculpt that 🍑 nicely, without neglecting your awesome upper body and core.',
                'goal_list': [103, 102],
                'equip_list': [28, 16],
                'difficulty': 98,
                'duration': 8,
                'duration_unit': 'weeks',
                'type': 'Gym',
                'age_group_list': ['Adults'],
                'created_at': '2025-06-19 07:29:50.109207'
            }
        ]
        
        df = pd.DataFrame(sample_data)
        logger.info(f"Created {len(df)} sample workout plans")
        return df
    
    def _preprocess_data(self, df):
        """Preprocess the workout plan data for machine learning"""
        # Create features for goals
        all_goals = set()
        for goals in df['goal_list']:
            if isinstance(goals, list):
                all_goals.update(goals)
        
        goal_features = {}
        for goal_id in all_goals:
            goal_features[f'goal_{goal_id}'] = df['goal_list'].apply(
                lambda x: 1 if isinstance(x, list) and goal_id in x else 0
            )
        
        # Create features for equipment
        all_equip = set()
        for equip in df['equip_list']:
            if isinstance(equip, list):
                all_equip.update(equip)
        
        equip_features = {}
        for equip_id in all_equip:
            equip_features[f'equip_{equip_id}'] = df['equip_list'].apply(
                lambda x: 1 if isinstance(x, list) and equip_id in x else 0
            )
        
        # Create features for age groups
        all_age_groups = set()
        for age_groups in df['age_group_list']:
            if isinstance(age_groups, list):
                all_age_groups.update(age_groups)
        
        age_features = {}
        for age_group in all_age_groups:
            age_features[f'age_{age_group}'] = df['age_group_list'].apply(
                lambda x: 1 if isinstance(x, list) and age_group in x else 0
            )
        
        # Create type features
        type_encoder = LabelEncoder()
        type_features = type_encoder.fit_transform(df['type'].fillna('Unknown'))
        
        # Combine all features
        feature_df = pd.DataFrame({
            'difficulty': df['difficulty'],
            'duration': df['duration'],
            'type_encoded': type_features,
            **goal_features,
            **equip_features,
            **age_features
        })
        
        return feature_df, type_encoder
    
    def _train_model(self, feature_df):
        """Train Random Forest model for recommendation"""
        # For recommendation, we'll use a hybrid approach:
        # 1. Random Forest for feature importance
        # 2. Content-based filtering with cosine similarity
        
        # Create a synthetic target variable based on plan popularity/rating
        # In real scenario, this would be based on user ratings/engagement
        np.random.seed(42)
        synthetic_rating = np.random.normal(4.0, 0.5, len(feature_df))
        synthetic_rating = np.clip(synthetic_rating, 1.0, 5.0)
        
        # Train Random Forest
        rf_model = RandomForestRegressor(
            n_estimators=100,
            max_depth=10,
            random_state=42,
            n_jobs=-1
        )
        
        rf_model.fit(feature_df, synthetic_rating)
        
        return rf_model, synthetic_rating
    
    def _load_or_create_model(self):
        """Load existing model or create new one"""
        model_file = settings.AI_MODEL_SETTINGS['model_file']
        data_file = settings.AI_MODEL_SETTINGS['data_file']
        
        # Create directories if they don't exist
        os.makedirs(os.path.dirname(model_file), exist_ok=True)
        
        try:
            # Try to load existing model and data
            if os.path.exists(model_file) and os.path.exists(data_file):
                with open(model_file, 'rb') as f:
                    self.model = pickle.load(f)
                with open(data_file, 'rb') as f:
                    self.data = pickle.load(f)
                self.last_reload = time.time()
                logger.info("Loaded existing AI model and data")
                return
        except Exception as e:
            logger.warning(f"Could not load existing model: {e}")
        
        # Create new model
        self._reload_model()
    
    def _reload_model(self):
        """Reload model and data from database"""
        logger.info("Reloading AI model and data...")
        data_file = settings.AI_MODEL_SETTINGS['data_file']
        model_file = settings.AI_MODEL_SETTINGS['model_file']
        # Load data from PostgreSQL
        df = self._load_data_from_postgres()
        
        # Preprocess data
        feature_df, type_encoder = self._preprocess_data(df)
        
        # Train model
        model, ratings = self._train_model(feature_df)
        
        # Save model and data
        model_data = {
            'model': model,
            'type_encoder': type_encoder,
            'feature_df': feature_df,
            'ratings': ratings,
            'original_df': df
        }
        
        # Save to temporary file first
        temp_file = settings.AI_MODEL_SETTINGS['temp_data_file']
        with open(temp_file, 'wb') as f:
            pickle.dump(model_data, f)
        
        # Then move to actual file (atomic operation)
        import shutil
        shutil.move(temp_file, data_file)
        
        # Save model separately
        with open(model_file, 'wb') as f:
            pickle.dump(model, f)
        
        self.model = model
        self.data = model_data
        self.last_reload = time.time()
        
        logger.info("AI model and data reloaded successfully")
    
    def _should_reload(self):
        """Check if model should be reloaded based on time interval"""
        current_time = time.time()
        return (current_time - self.last_reload) > settings.AI_MODEL_SETTINGS['reload_interval']
    
    def _create_user_features(self, user_preferences):
        """Create feature vector for user preferences with enhanced type and goal handling"""
        # Initialize feature vector with zeros
        feature_names = self.data['feature_df'].columns.tolist()
        user_features = pd.DataFrame(0, index=[0], columns=feature_names)
        
        # Set difficulty
        if 'difficulty' in user_preferences:
            user_features['difficulty'] = user_preferences['difficulty']
        
        # Set duration (default to 4 weeks)
        user_features['duration'] = user_preferences.get('duration', 4)
        
        # Enhanced workout types handling - prioritize type matching
        if 'workoutTypes' in user_preferences:
            type_ids = user_preferences['workoutTypes']
            logger.info(f"User workout types: {type_ids}")
            
            # Try to find the best matching type
            best_type_encoded = None
            for type_id in type_ids:
                if type_id in self.type_map:
                    type_name = self.type_map[type_id]
                    try:
                        type_encoded = self.data['type_encoder'].transform([type_name])[0]
                        best_type_encoded = type_encoded
                        logger.info(f"Selected workout type: {type_name} (ID: {type_id}, encoded: {type_encoded})")
                        break  # Use first matching type
                    except Exception as e:
                        logger.warning(f"Could not encode type {type_name}: {e}")
                        continue
            
            if best_type_encoded is not None:
                user_features['type_encoded'] = best_type_encoded
            else:
                logger.warning("No valid workout type found, using default")
        
        # Enhanced goals handling - give higher weight to user's primary goals
        if 'goals' in user_preferences:
            user_goals = user_preferences['goals']
            logger.info(f"User goals: {user_goals}")
            
            # Set goal features with enhanced importance
            for goal_id in user_goals:
                goal_col = f'goal_{goal_id}'
                if goal_col in user_features.columns:
                    user_features[goal_col] = 1
                    goal_name = self.goal_map.get(goal_id, f"Goal_{goal_id}")
                    logger.info(f"Set goal feature: {goal_name} (ID: {goal_id})")
                else:
                    logger.warning(f"Goal ID {goal_id} not found in feature columns")
        
        # Set equipment (lower priority than type and goals)
        if 'equipment' in user_preferences:
            for equip_id in user_preferences['equipment']:
                equip_col = f'equip_{equip_id}'
                if equip_col in user_features.columns:
                    user_features[equip_col] = 1
        
        # Set age groups (lower priority than type and goals)
        if 'ageGroups' in user_preferences:
            for age_group in user_preferences['ageGroups']:
                age_col = f'age_{age_group}'
                if age_col in user_features.columns:
                    user_features[age_col] = 1
        
        # Log the created feature vector for debugging
        logger.debug(f"Created user feature vector with {user_features.sum().sum()} active features")
        
        return user_features
    
    def recommend_plans(self, user_preferences, top_k=5):
        """Recommend workout plans based on user preferences with enhanced weights for type and goals"""
        # Check if model needs reloading
        if self._should_reload():
            self._reload_model()
        
        # Create user feature vector
        user_features = self._create_user_features(user_preferences)
        
        # Get feature importance from Random Forest
        feature_importance = self.model.feature_importances_
        feature_names = self.data['feature_df'].columns.tolist()
        
        # Create enhanced weights with higher importance for type and goals
        enhanced_weights = feature_importance.copy()
        
        # Boost weights for type-related features
        type_weight_boost = 4.0  # Increase type importance by 4.0x (was 2.5x)
        for i, feature_name in enumerate(feature_names):
            if feature_name == 'type_encoded':
                enhanced_weights[i] *= type_weight_boost
                logger.info(f"Boosted type_encoded weight from {feature_importance[i]:.4f} to {enhanced_weights[i]:.4f}")
        
        # Boost weights for goal-related features
        goal_weight_boost = 2.0  # Increase goal importance by 2.0x
        for i, feature_name in enumerate(feature_names):
            if feature_name.startswith('goal_'):
                enhanced_weights[i] *= goal_weight_boost
                logger.info(f"Boosted {feature_name} weight from {feature_importance[i]:.4f} to {enhanced_weights[i]:.4f}")
        
        # Calculate weighted similarity scores
        similarity_scores = []
        
        for idx, plan_features in self.data['feature_df'].iterrows():
            # Calculate cosine similarity
            similarity = cosine_similarity(
                user_features.values.reshape(1, -1),
                plan_features.values.reshape(1, -1)
            )[0][0]
            
            # Apply enhanced feature importance weights
            weighted_similarity = np.dot(
                np.abs(user_features.values[0] - plan_features.values),
                enhanced_weights
            )
            
            # Calculate type-specific bonus (increased from 0.3 to 0.5)
            type_bonus = 0
            if 'workoutTypes' in user_preferences and 'type_encoded' in feature_names:
                user_type_encoded = user_features['type_encoded'].iloc[0]
                plan_type_encoded = plan_features['type_encoded']
                if user_type_encoded == plan_type_encoded:
                    type_bonus = 0.5  # Increased bonus for matching workout type (was 0.3)
                    logger.debug(f"Type match bonus applied for plan {self.data['original_df'].iloc[idx]['plan_id']}")
            
            # Calculate goal-specific bonus
            goal_bonus = 0
            if 'goals' in user_preferences:
                user_goals = set(user_preferences['goals'])
                plan_goals = set()
                for goal_id in user_goals:
                    goal_col = f'goal_{goal_id}'
                    if goal_col in feature_names and plan_features[goal_col] == 1:
                        plan_goals.add(goal_id)
                
                if plan_goals:
                    goal_match_ratio = len(plan_goals) / len(user_goals)
                    goal_bonus = goal_match_ratio * 0.4  # Bonus proportional to goal matches
                    logger.debug(f"Goal bonus {goal_bonus:.3f} applied for plan {self.data['original_df'].iloc[idx]['plan_id']} (matched {len(plan_goals)}/{len(user_goals)} goals)")
            
            # Combine similarity scores with bonuses (higher is better)
            final_score = similarity - weighted_similarity * 0.1 + type_bonus + goal_bonus
            
            similarity_scores.append({
                'plan_id': self.data['original_df'].iloc[idx]['plan_id'],
                'score': final_score,
                'name': self.data['original_df'].iloc[idx]['name'],
                'type_bonus': type_bonus,
                'goal_bonus': goal_bonus,
                'base_similarity': similarity
            })
        
        # Sort by similarity score and return top_k recommendations
        similarity_scores.sort(key=lambda x: x['score'], reverse=True)
        
        recommended_plans = [item['plan_id'] for item in similarity_scores[:top_k]]
        
        # Log detailed scoring information for top recommendations
        logger.info(f"Top {min(3, len(similarity_scores))} recommendations with enhanced type/goal weights:")
        for i, item in enumerate(similarity_scores[:3]):
            logger.info(f"  {i+1}. Plan {item['plan_id']} ({item['name']}): "
                       f"score={item['score']:.4f}, base_sim={item['base_similarity']:.4f}, "
                       f"type_bonus={item['type_bonus']:.3f}, goal_bonus={item['goal_bonus']:.3f}")
        
        return recommended_plans

class FriendRecommender:
    def __init__(self):
        self.user_profiles = None
        self.user_workout_history = None
        self.exercise_data = None
        self.user_embeddings = None
        self.last_reload = 0
        self._load_or_create_model()
    
    def _load_data_from_postgres(self):
        """Load user profiles and workout history from PostgreSQL"""
        try:
            conn = psycopg2.connect(
                host=settings.POSTGRES_CONFIG['host'],
                port=settings.POSTGRES_CONFIG['port'],
                database=settings.POSTGRES_CONFIG['database'],
                user=settings.POSTGRES_CONFIG['user'],
                password=settings.POSTGRES_CONFIG['password']
            )
            
            # Load user profiles
            users_query = """
            SELECT 
                id,
                email,
                nickname,
                full_name,
                gender,
                birth_date,
                address,
                created_at
            FROM users
            WHERE enabled = true
            """
            
            users_df = pd.read_sql_query(users_query, conn)
            
            # Load workout history with exercise details
            history_query = """
            SELECT 
                uwh.history_id,
                uwh.user_id,
                uwh.completed_at,
                uwh.duration_completed_seconds,
                uwh.notes,
                e.exercise_id,
                e.name as exercise_name,
                e.instruction,
                wei.title,
                wei.sets_val,
                wei.reps_val,
                wei.secs_val,
                wei.kg_val,
                wei.lbs_val
            FROM user_workout_history uwh
            JOIN workout_exercise_instance wei ON uwh.workout_exercise_instance_id = wei.workout_exercise_instance_id
            JOIN exercise e ON wei.exercise_id = e.exercise_id
            ORDER BY uwh.completed_at DESC
            """
            
            history_df = pd.read_sql_query(history_query, conn)
            
            # Load exercise data
            exercise_query = """
            SELECT 
                exercise_id,
                name,
                instruction,
                img_male,
                img_female
            FROM exercise
            """
            
            exercise_df = pd.read_sql_query(exercise_query, conn)
            
            conn.close()
            
            logger.info(f"Loaded {len(users_df)} users, {len(history_df)} workout records, {len(exercise_df)} exercises")
            return users_df, history_df, exercise_df
            
        except Exception as e:
            logger.error(f"Error loading data from PostgreSQL: {e}")
            return self._create_sample_data()
    
    def _create_sample_data(self):
        """Create sample data for testing when database is not available"""
        # Sample users
        users_data = [
            {
                'id': 1,
                'email': 'john@example.com',
                'nickname': 'JohnFitness',
                'full_name': 'John Smith',
                'gender': 'MALE',
                'birth_date': '1990-05-15',
                'address': 'New York, NY',
                'created_at': '2024-01-01 10:00:00'
            },
            {
                'id': 2,
                'email': 'sarah@example.com',
                'nickname': 'SarahFit',
                'full_name': 'Sarah Johnson',
                'gender': 'FEMALE',
                'birth_date': '1992-08-20',
                'address': 'Los Angeles, CA',
                'created_at': '2024-01-15 14:30:00'
            },
            {
                'id': 3,
                'email': 'mike@example.com',
                'nickname': 'MikeGym',
                'full_name': 'Mike Wilson',
                'gender': 'MALE',
                'birth_date': '1988-12-10',
                'address': 'Chicago, IL',
                'created_at': '2024-02-01 09:15:00'
            },
            {
                'id': 4,
                'email': 'emma@example.com',
                'nickname': 'EmmaYoga',
                'full_name': 'Emma Davis',
                'gender': 'FEMALE',
                'birth_date': '1995-03-25',
                'address': 'Miami, FL',
                'created_at': '2024-02-10 16:45:00'
            },
            {
                'id': 5,
                'email': 'alex@example.com',
                'nickname': 'AlexRunner',
                'full_name': 'Alex Brown',
                'gender': 'MALE',
                'birth_date': '1991-07-08',
                'address': 'Seattle, WA',
                'created_at': '2024-01-20 11:20:00'
            }
        ]
        
        # Sample exercises
        exercises_data = [
            {
                'exercise_id': 1,
                'name': 'Push-ups',
                'instruction': 'Standard push-up exercise',
                'img_male': 'pushup_male.jpg',
                'img_female': 'pushup_female.jpg'
            },
            {
                'exercise_id': 2,
                'name': 'Squats',
                'instruction': 'Bodyweight squat exercise',
                'img_male': 'squat_male.jpg',
                'img_female': 'squat_female.jpg'
            },
            {
                'exercise_id': 3,
                'name': 'Deadlift',
                'instruction': 'Barbell deadlift exercise',
                'img_male': 'deadlift_male.jpg',
                'img_female': 'deadlift_female.jpg'
            },
            {
                'exercise_id': 4,
                'name': 'Running',
                'instruction': 'Cardio running exercise',
                'img_male': 'running_male.jpg',
                'img_female': 'running_female.jpg'
            },
            {
                'exercise_id': 5,
                'name': 'Yoga Flow',
                'instruction': 'Vinyasa yoga sequence',
                'img_male': 'yoga_male.jpg',
                'img_female': 'yoga_female.jpg'
            }
        ]
        
        # Sample workout history
        history_data = [
            {'history_id': 1, 'user_id': 1, 'exercise_id': 1, 'exercise_name': 'Push-ups', 'completed_at': '2024-06-19 08:00:00', 'duration_completed_seconds': 300},
            {'history_id': 2, 'user_id': 1, 'exercise_id': 2, 'exercise_name': 'Squats', 'completed_at': '2024-06-19 08:05:00', 'duration_completed_seconds': 240},
            {'history_id': 3, 'user_id': 2, 'exercise_id': 4, 'exercise_name': 'Running', 'completed_at': '2024-06-19 07:00:00', 'duration_completed_seconds': 1800},
            {'history_id': 4, 'user_id': 2, 'exercise_id': 5, 'exercise_name': 'Yoga Flow', 'completed_at': '2024-06-18 18:00:00', 'duration_completed_seconds': 3600},
            {'history_id': 5, 'user_id': 3, 'exercise_id': 3, 'exercise_name': 'Deadlift', 'completed_at': '2024-06-19 09:00:00', 'duration_completed_seconds': 600},
            {'history_id': 6, 'user_id': 3, 'exercise_id': 1, 'exercise_name': 'Push-ups', 'completed_at': '2024-06-19 09:10:00', 'duration_completed_seconds': 300},
            {'history_id': 7, 'user_id': 4, 'exercise_id': 5, 'exercise_name': 'Yoga Flow', 'completed_at': '2024-06-19 06:00:00', 'duration_completed_seconds': 3600},
            {'history_id': 8, 'user_id': 5, 'exercise_id': 4, 'exercise_name': 'Running', 'completed_at': '2024-06-19 07:30:00', 'duration_completed_seconds': 2400},
        ]
        
        users_df = pd.DataFrame(users_data)
        history_df = pd.DataFrame(history_data)
        exercise_df = pd.DataFrame(exercises_data)
        
        logger.info(f"Created sample data: {len(users_df)} users, {len(history_df)} workout records, {len(exercise_df)} exercises")
        return users_df, history_df, exercise_df
    
    def _create_user_embeddings(self, users_df, history_df, exercise_df):
        """Create user embeddings based on profile and workout history"""
        user_embeddings = {}
        
        for _, user in users_df.iterrows():
            user_id = user['id']
            
            # Profile features
            profile_features = {
                'age': (datetime.now() - pd.to_datetime(user['birth_date'])).days / 365.25 if user['birth_date'] else 30,
                'gender_encoded': 1 if user['gender'] == 'MALE' else 0,
                'days_since_joined': (datetime.now() - pd.to_datetime(user['created_at'])).days,
                'workout_count': len(history_df[history_df['user_id'] == user_id]),
                'total_duration': history_df[history_df['user_id'] == user_id]['duration_completed_seconds'].sum(),
                'avg_duration': history_df[history_df['user_id'] == user_id]['duration_completed_seconds'].mean() or 0
            }
            
            # Workout history features  
            user_history = history_df[history_df['user_id'] == user_id]
            
            # Exercise preferences (frequency)
            exercise_counts = user_history['exercise_id'].value_counts()
            exercise_preferences = {}
            for exercise_id in exercise_df['exercise_id']:
                exercise_preferences[f'exercise_{exercise_id}'] = exercise_counts.get(exercise_id, 0)
            
            # Workout patterns
            workout_patterns = {
                'morning_workouts': len(user_history[user_history['completed_at'].dt.hour < 12]),
                'afternoon_workouts': len(user_history[(user_history['completed_at'].dt.hour >= 12) & (user_history['completed_at'].dt.hour < 17)]),
                'evening_workouts': len(user_history[user_history['completed_at'].dt.hour >= 17]),
                'weekend_workouts': len(user_history[user_history['completed_at'].dt.dayofweek >= 5])
            }
            
            # Combine all features
            user_embedding = {**profile_features, **exercise_preferences, **workout_patterns}
            user_embeddings[user_id] = user_embedding
        
        return user_embeddings
    
    def _load_or_create_model(self):
        """Load existing model or create new one"""
        model_file = settings.AI_MODEL_SETTINGS['model_file'].parent / 'friend_recommender.pkl'
        data_file = settings.AI_MODEL_SETTINGS['data_file'].parent / 'friend_data.pkl'
        
        # Create directories if they don't exist
        os.makedirs(os.path.dirname(model_file), exist_ok=True)
        
        try:
            # Try to load existing model and data
            if os.path.exists(model_file) and os.path.exists(data_file):
                with open(model_file, 'rb') as f:
                    self.user_embeddings = pickle.load(f)
                with open(data_file, 'rb') as f:
                    data = pickle.load(f)
                    self.user_profiles = data['user_profiles']
                    self.user_workout_history = data['user_workout_history']
                    self.exercise_data = data['exercise_data']
                self.last_reload = time.time()
                logger.info("Loaded existing friend recommendation model and data")
                return
        except Exception as e:
            logger.warning(f"Could not load existing friend model: {e}")
        
        # Create new model
        self._reload_model()
    
    def _reload_model(self):
        """Reload model and data from database"""
        logger.info("Reloading friend recommendation model and data...")
        data_file = settings.AI_MODEL_SETTINGS['data_file'].parent / 'friend_data.pkl'
        model_file = settings.AI_MODEL_SETTINGS['model_file'].parent / 'friend_recommender.pkl'
        # Load data from PostgreSQL
        users_df, history_df, exercise_df = self._load_data_from_postgres()
        
        # Create user embeddings
        user_embeddings = self._create_user_embeddings(users_df, history_df, exercise_df)
        
        # Save data
        data = {
            'user_profiles': users_df,
            'user_workout_history': history_df,
            'exercise_data': exercise_df
        }
        
        # Save to temporary file first
        temp_file = settings.AI_MODEL_SETTINGS['data_file'].parent / 'friend_data_temp.pkl'
        with open(temp_file, 'wb') as f:
            pickle.dump(data, f)
        
        # Then move to actual file (atomic operation)
        import shutil
        shutil.move(temp_file, data_file)
        
        # Save embeddings separately
        with open(model_file, 'wb') as f:
            pickle.dump(user_embeddings, f)
        
        self.user_profiles = users_df
        self.user_workout_history = history_df
        self.exercise_data = exercise_df
        self.user_embeddings = user_embeddings
        self.last_reload = time.time()
        
        logger.info("Friend recommendation model and data reloaded successfully")
    
    def _should_reload(self):
        """Check if model should be reloaded based on time interval"""
        current_time = time.time()
        return (current_time - self.last_reload) > settings.AI_MODEL_SETTINGS['reload_interval']
    
    def recommend_friends(self, user_id, top_k=5):
        """Recommend friends based on user profile and workout history"""
        # Check if model needs reloading
        if self._should_reload():
            self._reload_model()
        
        # Check if user exists
        if user_id not in self.user_embeddings:
            logger.warning(f"User {user_id} not found in embeddings")
            return []
        
        # Get user embedding
        user_embedding = self.user_embeddings[user_id]
        
        # Calculate similarities with other users
        similarities = []
        
        for other_user_id, other_embedding in self.user_embeddings.items():
            if other_user_id == user_id:
                continue
            
            # Calculate cosine similarity
            user_vector = np.array(list(user_embedding.values()))
            other_vector = np.array(list(other_embedding.values()))
            
            # Normalize vectors
            user_norm = np.linalg.norm(user_vector)
            other_norm = np.linalg.norm(other_vector)
            
            if user_norm == 0 or other_norm == 0:
                similarity = 0
            else:
                similarity = np.dot(user_vector, other_vector) / (user_norm * other_norm)
            
            # Get user profile for additional info
            user_profile = self.user_profiles[self.user_profiles['id'] == other_user_id].iloc[0]
            
            similarities.append({
                'user_id': other_user_id,
                'similarity_score': similarity,
                'nickname': user_profile['nickname'],
                'full_name': user_profile['full_name'],
                'gender': user_profile['gender']
            })
        
        # Sort by similarity score and return top_k recommendations
        similarities.sort(key=lambda x: x['similarity_score'], reverse=True)
        
        recommended_friends = [item['user_id'] for item in similarities[:top_k]]
        
        logger.info(f"Recommended friends for user {user_id}: {recommended_friends}")
        
        return recommended_friends

# Global instances
workout_recommender = WorkoutRecommender()
friend_recommender = FriendRecommender() 